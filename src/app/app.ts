import { Component, ElementRef, HostListener, ViewChild, signal } from '@angular/core';
import { RouterOutlet } from '@angular/router';

@Component({
  selector: 'app-root',
  imports: [RouterOutlet],
  templateUrl: './app.html',
  styleUrl: './app.css'
})
export class App {

  protected readonly title = signal('omh-accounting');

  menuOpen = false;


  @ViewChild('navbar') navbar!: ElementRef;



  toggleMenu() {
    this.menuOpen = !this.menuOpen;
  }



  @HostListener('document:click', ['$event'])
  onClickOutside(event: MouseEvent) {

    if (!this.menuOpen) return;


    const clickedInside =
      this.navbar.nativeElement.contains(event.target);


    if (!clickedInside) {
      this.menuOpen = false;
    }

  }





  scrollToSection(event: Event, sectionId: string) {

    event.preventDefault();


    const element =
      document.getElementById(sectionId);


    if (!element) return;



    const offset = -100;


    const position =
      element.getBoundingClientRect().top
      + window.pageYOffset
      + offset;



    window.scrollTo({

      top: position,

      behavior: 'smooth'

    });



    this.menuOpen = false;

  }

}