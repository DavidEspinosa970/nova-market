// js/app.js - Versión mejorada
const novaMarket = {
    // Estado de la aplicación
    state: {
        products: [],
        cart: [],
        wishlist: [],
        currentUser: null,
        currentView: 'grid',
        currentCategory: 'all',
        orders: [],
        trackingNumbers: {},
        isAdmin: false,
        editingProductId: null,
        hasUnsavedChanges: false,
        autoSaveTimeout: null
    },

    // Inicialización mejorada
    init() {
        this.loadUserData(); // Cargar primero los datos guardados
        this.setupDefaultProducts(); // Configurar productos por defecto solo si es necesario
        this.setupEventListeners();
        this.setupAutoSave();
        this.updateUI();
        this.renderProducts();
    },

    // Configurar productos por defecto solo si no hay productos guardados
    setupDefaultProducts() {
        // Si no hay productos guardados, cargar los productos por defecto
        if (this.state.products.length === 0) {
            this.state.products = [
                {
                    id: 1,
                    name: "iPhone 15 Pro",
                    price: 999,
                    image: "https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=300",
                    category: "tecnologia",
                    description: "El último iPhone con todas las funciones avanzadas. Pantalla Super Retina XDR de 6.1 pulgadas, chip A17 Pro, sistema de cámara profesional y diseño en titanio. Perfecto para quienes buscan lo mejor en tecnología móvil.",
                    rating: 4.8,
                    stock: 25,
                    isOffer: true
                },
                {
                    id: 2,
                    name: "Samsung Galaxy S24",
                    price: 899,
                    image: "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=300",
                    category: "tecnologia",
                    description: "Smartphone Android de última generación con pantalla Dynamic AMOLED 2X de 6.2 pulgadas, procesador Snapdragon 8 Gen 3 y cámara triple de 50MP. Batería de larga duración y carga rápida.",
                    rating: 4.6,
                    stock: 30,
                    isOffer: false
                },
                {
                    id: 3,
                    name: "Camiseta Básica Algodón",
                    price: 25,
                    image: "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=300",
                    category: "ropa",
                    description: "Camiseta de algodón 100% de alta calidad. Corte clásico, cuello redondo y costuras reforzadas. Disponible en múltiples colores. Ideal para uso diario, cómoda y resistente.",
                    rating: 4.3,
                    stock: 100,
                    isOffer: true
                }
            ];
            this.markUnsavedChanges(); // Marcar cambios para guardar
        }
    },

    // Guardar datos de usuario MEJORADO
    saveUserData() {
        try {
            const userData = {
                currentUser: this.state.currentUser,
                cart: this.state.cart,
                wishlist: this.state.wishlist,
                orders: this.state.orders,
                trackingNumbers: this.state.trackingNumbers,
                products: this.state.products,
                isAdmin: this.state.isAdmin,
                lastSaved: new Date().toISOString() // Añadir timestamp
            };
            
            localStorage.setItem('novaMarketData', JSON.stringify(userData));
            console.log('Datos guardados correctamente en localStorage');
        } catch (error) {
            console.error('Error al guardar en localStorage:', error);
            this.showNotification('Error al guardar los datos', 'error');
        }
    },

    // Cargar datos de usuario MEJORADO
    loadUserData() {
        try {
            const savedData = localStorage.getItem('novaMarketData');
            if (savedData) {
                const data = JSON.parse(savedData);
                
                // Cargar todos los datos guardados, priorizando los del localStorage
                this.state.currentUser = data.currentUser || null;
                this.state.cart = data.cart || [];
                this.state.wishlist = data.wishlist || [];
                this.state.orders = data.orders || [];
                this.state.trackingNumbers = data.trackingNumbers || {};
                this.state.products = data.products || []; // Priorizar productos guardados
                this.state.isAdmin = data.isAdmin || false;
                
                console.log('Datos cargados desde localStorage');
                
                if (this.state.isAdmin) {
                    this.toggleAdminPanel();
                }
            }
        } catch (error) {
            console.error('Error al cargar desde localStorage:', error);
            this.showNotification('Error al cargar los datos guardados', 'error');
        }
    },

    // Función para exportar datos (útil para respaldo)
    exportUserData() {
        const data = {
            currentUser: this.state.currentUser,
            cart: this.state.cart,
            wishlist: this.state.wishlist,
            orders: this.state.orders,
            trackingNumbers: this.state.trackingNumbers,
            products: this.state.products,
            isAdmin: this.state.isAdmin,
            exportedAt: new Date().toISOString()
        };
        
        const dataStr = JSON.stringify(data, null, 2);
        const dataBlob = new Blob([dataStr], {type: 'application/json'});
        
        const url = URL.createObjectURL(dataBlob);
        const link = document.createElement('a');
        link.href = url;
        link.download = `nova-market-backup-${new Date().toISOString().split('T')[0]}.json`;
        document.body.appendChild(link);
        link.click();
        document.body.removeChild(link);
        URL.revokeObjectURL(url);
        
        this.showNotification('Datos exportados correctamente', 'success');
    },

    // Función para importar datos
    importUserData(event) {
        const file = event.target.files[0];
        if (!file) return;
        
        const reader = new FileReader();
        reader.onload = (e) => {
            try {
                const data = JSON.parse(e.target.result);
                
                // Validar estructura básica
                if (typeof data !== 'object') {
                    throw new Error('Formato de archivo inválido');
                }
                
                // Confirmar importación
                if (confirm('¿Estás seguro de que quieres importar estos datos? Se sobrescribirán los datos actuales.')) {
                    this.state.currentUser = data.currentUser || null;
                    this.state.cart = data.cart || [];
                    this.state.wishlist = data.wishlist || [];
                    this.state.orders = data.orders || [];
                    this.state.trackingNumbers = data.trackingNumbers || {};
                    this.state.products = data.products || [];
                    this.state.isAdmin = data.isAdmin || false;
                    
                    this.markUnsavedChanges();
                    this.saveUserData();
                    this.renderProducts();
                    this.updateUI();
                    
                    if (this.state.isAdmin) {
                        this.toggleAdminPanel();
                    }
                    
                    this.showNotification('Datos importados correctamente', 'success');
                }
            } catch (error) {
                console.error('Error al importar datos:', error);
                this.showNotification('Error al importar los datos. Verifica el formato del archivo.', 'error');
            }
        };
        reader.readAsText(file);
        
        // Limpiar input
        event.target.value = '';
    },

    // Función para limpiar todos los datos
    clearAllData() {
        if (confirm('¿Estás seguro de que quieres eliminar TODOS los datos? Esta acción no se puede deshacer.')) {
            localStorage.removeItem('novaMarketData');
            this.state.currentUser = null;
            this.state.cart = [];
            this.state.wishlist = [];
            this.state.orders = [];
            this.state.trackingNumbers = {};
            this.state.products = [];
            this.state.isAdmin = false;
            
            // Recargar productos por defecto
            this.setupDefaultProducts();
            this.renderProducts();
            this.updateUI();
            this.toggleAdminPanel();
            
            this.showNotification('Todos los datos han sido eliminados', 'info');
        }
    },

    // Modificar handleProductForm para asegurar el guardado
    handleProductForm(e) {
        e.preventDefault();
        
        const productData = {
            name: document.getElementById('productName').value,
            price: parseFloat(document.getElementById('productPrice').value),
            image: document.getElementById('productImage').value,
            category: document.getElementById('productCategory').value,
            description: document.getElementById('productDescription').value,
            rating: parseFloat(document.getElementById('productRating').value),
            stock: parseInt(document.getElementById('productStock').value),
            isOffer: document.getElementById('productIsOffer').checked
        };
        
        if (this.state.editingProductId) {
            // Editar producto existente
            const productIndex = this.state.products.findIndex(p => p.id === this.state.editingProductId);
            if (productIndex !== -1) {
                this.state.products[productIndex] = {
                    ...this.state.products[productIndex],
                    ...productData
                };
                this.showNotification('Producto actualizado correctamente', 'success');
            }
        } else {
            // Agregar nuevo producto
            const newProduct = {
                id: Date.now(), // ID único basado en timestamp
                ...productData
            };
            this.state.products.push(newProduct);
            this.showNotification('Producto agregado correctamente', 'success');
        }
        
        this.markUnsavedChanges();
        this.saveUserData(); // Guardar inmediatamente
        this.renderProducts();
        this.closeModal('productFormModal');
    },

    // Modificar completePurchase para asegurar el guardado
    completePurchase() {
        const name = document.getElementById('checkoutName').value;
        const phone = document.getElementById('checkoutPhone').value;
        const address = document.getElementById('checkoutAddress').value;
        
        if (!name || !phone || !address) {
            this.showNotification('Por favor, completa todos los campos', 'error');
            return;
        }
        
        // Generar número de guía
        const trackingNumber = 'NM' + Date.now().toString().slice(-8);
        
        // Crear orden
        const order = {
            id: Date.now(),
            date: new Date().toLocaleDateString(),
            items: [...this.state.cart],
            total: this.state.cart.reduce((sum, item) => sum + (item.price * item.quantity), 0),
            shipping: this.state.cart.reduce((sum, item) => sum + (item.price * item.quantity), 0) > 50 ? 0 : 5.99,
            customer: {
                name: name,
                phone: phone,
                address: address
            },
            status: 'processing',
            trackingNumber: trackingNumber,
            trackingUpdates: this.generateTrackingUpdates()
        };
        
        // Guardar orden
        this.state.orders.push(order);
        this.state.trackingNumbers[trackingNumber] = order;
        
        // Limpiar carrito
        this.state.cart = [];
        
        this.markUnsavedChanges();
        this.saveUserData(); // Guardar inmediatamente después de la compra
        
        // Cerrar modales
        this.closeModal('checkoutModal');
        
        // Mostrar confirmación
        this.showOrderConfirmation(order);
    }
};

// Agregar botones de administración para exportar/importar datos
// En la sección del panel de administración, agregar:
/*
<div class="admin-actions">
    <button class="btn btn-primary" onclick="novaMarket.showAddProductModal()">
        <i class="fas fa-plus"></i> Agregar Producto
    </button>
    <button class="btn btn-outline" onclick="novaMarket.exportUserData()">
        <i class="fas fa-download"></i> Exportar Datos
    </button>
    <label class="btn btn-outline" style="cursor: pointer;">
        <i class="fas fa-upload"></i> Importar Datos
        <input type="file" accept=".json" style="display: none;" onchange="novaMarket.importUserData(event)">
    </label>
    <button class="btn btn-danger" onclick="novaMarket.clearAllData()">
        <i class="fas fa-trash"></i> Limpiar Datos
    </button>
    <button class="btn btn-outline" onclick="novaMarket.toggleAdminMode()">
        <i class="fas fa-times"></i> Salir del Modo Admin
    </button>
</div>
*/