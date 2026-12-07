# Tema ASC 2024 - Simulator de gestiune a memoriei (x86 Assembly)

Implementare in limbajul assembly x86 a managementului unui dispozitiv de
stocare liniar, realizata pentru tema de la Arhitectura Sistemelor de Calcul.
Proiectul modeleaza operatiile de alocare, cautare, stergere si
defragmentare a fisierelor.

## Cerinta implementata

Cerinta 0x00 prezinta o memorie unidimensionala cu:

- capacitate totală: 8 MB;
- dimensiune de bloc: 8 kB;
- 1024 de blocuri numerotate de la 0 la 1023;
- descriptori de fisier intre 1 si 255;
- stocare contigua a fiecarui fisier;
- necesitatea a cel putin doua blocuri pentru un fisier;
- în fiecare bloc poate fi stocat continutul unui singur fisier.

Dimensiunea in blocuri se calculeaza rotunjind in sus valoarea dimensiunii
fisierului exprimata in kB la un multiplu de 8:

```text
numar_blocuri = (dimensiune_kB + 7) / 8
```

## Operatii

Programul citeste mai intai numarul `O` de operatii. Apoi, pentru fiecare
operatie, citeste codul operatiei:

| Cod | Operatie | Descriere |
|---:|---|---|
| `1` | `ADD` | Adauga una sau mai multe fisiere |
| `2` | `GET` | Returneaza intervalul ocupat de un fisier |
| `3` | `DELETE` | Sterge un fisier si elibereaza blocurile sale |
| `4` | `DEFRAGMENTATION` | Compacteaza fisierele incepand cu blocul 0 |

### ADD

Urmeaza numarul `N` de fisiere, apoi `2 * N` valori:

```text
descriptor_fisier
dimensiune_kB
```

Pentru fiecare fisier se cauta primul interval liber suficient de mare,
parcurs de la stanga la dreapta.

Rezultat:

```text
descriptor: (bloc_start, bloc_end)
```

Daca fisierul nu poate fi alocat, se afiseaza:

```text
descriptor: (0, 0)
```

### GET

Se citeste un descriptor de fisier. Programul afiseaza intervalul inchis
al blocurilor ocupate de fisier:

```text
(bloc_start, bloc_end)
```

Pentru un fisier existent sau `(0, 0)` pentru unul inexistent.

### DELETE

Se citeste descriptorul fisierului de sters. Blocurile ocupate de acesta
primesc valoarea `0`, iar memoria este afisata sub forma intervalelor
fisierelor ramase.

### DEFRAGMENTATION

Blocurile ocupate sunt compacteaza la inceputul memoriei, fara goluri.
Ordinea fisierelor ramase este pastrata, iar memoria este afisata cu acelasi
format ca pentru operatia `ADD`.

## Formatul intrarii

```text
O
cod_operatie
[date specifice operatiei]
...
```

## Exemplu din cerinta

```text
4
1
5
1 124
4 350
121 75
254 1024
70 30
2
121
3
4
4
```

Rezultatul asteptat pentru exemplul de mai sus este:

```text
1: (0, 15)
4: (16, 59)
121: (60, 69)
254: (70, 197)
70: (198, 201)
(60, 69)
1: (0, 15)
121: (60, 69)
254: (70, 197)
70: (198, 201)
1: (0, 15)
121: (16, 25)
254: (26, 153)
70: (154, 157)
```

## Compilare

Pe Linux este necesar GCC cu suport pentru executabile 32-bit:

```bash
sudo apt update
sudo apt install gcc-multilib
gcc -m32 -no-pie 132_Necula_RaresAndrei_0.s -o task00
```

Pentru a evita introducerea inputului manual, se poate folosi redirectionarea
standard:

```bash
./task00 < input.txt
```

## Fisiere

- `132_Necula_RaresAndrei_0.s` - implementarea in Assembly x86 32-bit;
- `Arhitectura Sistemelor de Calcul (ASC) - Tema Laborator 2024.pdf` -
  cerinta oficiala;

## Tehnologii utilizate

- Assembly x86 (sintaxa AT&T);
- GCC (`-m32`);
- Biblioteca standard C (`scanf`, `printf`);
- Linux.
