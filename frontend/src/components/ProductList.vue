<template>
  <div>
    <h1>Products</h1>
    <ul v-if="products.length">
      <li v-for="product in products" :key="product.id">
        <strong>{{ product.name }}</strong> - {{ product.description }} (${{ product.price }})
      </li>
    </ul>
    <p v-else>Loading products...</p>
  </div>
</template>

<script lang="ts">
import { defineComponent, onMounted, ref } from 'vue';

interface Product {
  id: number;
  name: string;
  description: string;
  price: number;
}

export default defineComponent({
  name: 'ProductList',
  setup() {
    const products = ref<Product[]>([]);

    onMounted(async () => {
      try {
        const response = await fetch('http://localhost:3000/products');
        products.value = await response.json();
      } catch (error) {
        console.error('Failed to fetch products:', error);
      }
    });

    return { products };
  },
});
</script>
