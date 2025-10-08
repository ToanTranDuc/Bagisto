<?php

return [
    'cashondelivery'  => [
        'code'        => 'cashondelivery',
        'title'       => 'Cash On Delivery',
        'description' => 'Cash On Delivery',
        'class'       => 'Webkul\Payment\Payment\CashOnDelivery',
        'active'      => true,
        'sort'        => 1,
    ],

    // Đã loại bỏ Money Transfer - chỉ giữ COD
    // 'moneytransfer'   => [
    //     'code'        => 'moneytransfer',
    //     'title'       => 'Money Transfer',
    //     'description' => 'Money Transfer',
    //     'class'       => 'Webkul\Payment\Payment\MoneyTransfer',
    //     'active'      => true,
    //     'sort'        => 2,
    // ],
];
