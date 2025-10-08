<?php

return [

    /**
     * The path of the convention file.
     */
    'convention' => Webkul\Core\CoreConvention::class,

    /**
     * Example:
     *
     * VendorA\ModuleX\Providers\ModuleServiceProvider::class,
     * VendorB\ModuleY\Providers\ModuleServiceProvider::class,
     */
    'modules' => [
        // Core & Admin
        \Webkul\Core\Providers\ModuleServiceProvider::class,
        \Webkul\Admin\Providers\ModuleServiceProvider::class,
        
        // Product Catalog
        \Webkul\Product\Providers\ModuleServiceProvider::class,
        \Webkul\Category\Providers\ModuleServiceProvider::class,
        \Webkul\Attribute\Providers\ModuleServiceProvider::class,
        \Webkul\BookingProduct\Providers\ModuleServiceProvider::class,
        
        // Customers & Access Control
        \Webkul\Customer\Providers\ModuleServiceProvider::class,
        \Webkul\User\Providers\ModuleServiceProvider::class,
        
        // Cart, Checkout & Orders
        \Webkul\Checkout\Providers\ModuleServiceProvider::class,
        \Webkul\Payment\Providers\ModuleServiceProvider::class,
        \Webkul\Paypal\Providers\ModuleServiceProvider::class,
        \Webkul\Sales\Providers\ModuleServiceProvider::class,
        \Webkul\Shipping\Providers\ModuleServiceProvider::class,
        
        // Inventory
        \Webkul\Inventory\Providers\ModuleServiceProvider::class,
        
        // Promotions & Rules
        \Webkul\Marketing\Providers\ModuleServiceProvider::class,
        \Webkul\Rule\Providers\ModuleServiceProvider::class,
        \Webkul\CatalogRule\Providers\ModuleServiceProvider::class,
        \Webkul\CartRule\Providers\ModuleServiceProvider::class,
        
        // UI & Tax
        \Webkul\Tax\Providers\ModuleServiceProvider::class,
        \Webkul\Theme\Providers\ModuleServiceProvider::class,
        \Webkul\Shop\Providers\ModuleServiceProvider::class,
    ],];
