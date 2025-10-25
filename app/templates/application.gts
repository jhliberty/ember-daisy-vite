import { pageTitle } from 'ember-page-title';
import Navbar from '../components/navbar';

<template>
  {{pageTitle "Sixeight"}}

  <Navbar />
  {{outlet}}
</template>
