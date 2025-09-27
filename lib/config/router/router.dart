import 'package:hello/presentation/Screen/Screen.dart';
import 'package:hello/presentation/Screen/peticion/peticion.dart';
import 'app_router.dart';
import 'package:flutter/material.dart';

class Routers {

  static final List<AppRouter> routes = [
    AppRouter(
      patch: '/',
      title: 'Home',
      icon: Icons.home,
      descripcion: 'Esto es una descripcion de casa',
      builder: (context) => const HomeScreen(),
    ),
    AppRouter(
      patch: '/button',
      title: 'Button',
      icon: Icons.add,
      descripcion: 'Esto es una descripcion de button',
      builder: (context) => const ButtonScreep(),
    ),
    AppRouter(
      patch: '/card',
      title: 'Card',
      icon: Icons.card_travel,
      descripcion: 'Esto es una descripcion de card',
      builder: (context) => const CardScreen(),
    ),
    AppRouter(
      patch: '/form',
      title: 'Formulario',
      icon: Icons.format_align_center,
      descripcion: 'Esto es una descripcion de formulario',
      builder: (context) => const FormScreen(),
    ),
    AppRouter(
      patch: '/contador',
      title: 'Contador',
      icon: Icons.timer,
      descripcion: 'Esto es una descripcion de contador',
      builder: (context) => const ContadorScreen(),
    ),
    AppRouter(
      patch: '/peticion',
      title: 'Peticion',
      icon: Icons.person,
      descripcion: 'Esto es una descripcion de peticion',
      builder: (context) => const PeticionScreen(),
    ),
  ];

  static route() => {
    for (var pages in routes) pages.patch: pages.builder
  };
}