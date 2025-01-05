.section .note.GNU-stack,"",@progbits
.data
    # int main()
    format_scanf: .asciz "%d"
    v: .space 4096
    dimensiune_maxima: .long 1024
    numar_operatii: .long 0
    operatie: .long 0

    # void OUTPUT_ARRAY_ELEMENTS(int v[], int dimensiune_maxima)
    descriptor_afisare: .long 0
    i_afisare: .long 0
    inceput_afisare: .long 0
    sfarsit_afisare: .long 0
    format_printf_afisare: .asciz "%d: (%d, %d)\n"

    # void ADD(int v[], int dimensiune_maxima)
    numar_fisiere_add: .long 0
    descriptor_add: .long 0
    dimensiune_fisier_add: .long 0
    i_add: .long 0
    j_add: .long 0
    ok_add: .long 0
    iesire_add: .long 0
    format_printf_add: .asciz "%d: (%d, %d)\n"
    format_printf_add_case_zero: .asciz "%d: (0, 0)\n"

    # void GET(int v[], int dimensiune_maxima)
    descriptor_get: .long 0
    i_get: .long 0
    inceput_get: .long 0
    sfarsit_get: .long 0
    format_printf_get: .asciz "(%d, %d)\n"

    # void DELETE(int v[], int dimensiune_maxima)
    descriptor_delete: .long 0
    i_delete: .long 0
    inceput_delete: .long 0
    sfarsit_delete: .long 0

    # void DEFRAGMENTATION(int v[], int dimensiune_maxima)
    i_defragmentation: .long 0
    j_defragmentation: .long 0
    v_defragmentation: .space 4096
.text
.global main
main:
    # cin >> numar_operatii;
    pushl $numar_operatii
    pushl $format_scanf
    call scanf
    popl %eax
    popl %eax

et_while_main:
    # while (numar_operatii)
    movl numar_operatii, %eax
    cmpl $0, %eax
    je et_exit

    # cin >> operatie;
    pushl $operatie
    pushl $format_scanf
    call scanf
    popl %eax
    popl %eax

    ## if (operatie == 1) {...}
    movl operatie, %eax
    cmp $1, %eax
    je et_add

    ## if (operatie == 2) {...}
    movl operatie, %eax
    cmp $2, %eax
    je et_get

    ## if (operatie == 3) {...}
    movl operatie, %eax
    cmp $3, %eax
    je et_delete

    ## if (operatie == 4) {...}
    movl operatie, %eax
    cmp $4, %eax
    je et_defragmentation

et_numar_operatii:
    # numar_operatii--;
    movl numar_operatii, %eax
    decl %eax
    movl %eax, numar_operatii
    jmp et_while_main

et_afisare:
    # inceput_afisare = -1;
    movl $-1, inceput_afisare

    # for (i = 0; i < dimensiune_maxima; i++)
    movl $0, i_afisare
et_for_afisare_1:
    movl i_afisare, %eax
    cmpl dimensiune_maxima, %eax
    jge et_for_afisare_1_end

    ## if (v[i])
    movl i_afisare, %eax
    leal v, %edi
    movl (%edi, %eax, 4), %ebx
    cmpl $0, %ebx
    je et_if_afisare_1

    ## if (inceput_afisare == -1)
    movl inceput_afisare, %eax
    cmpl $-1, %eax
    jne et_if_afisare_2

    # descriptor_afisare = v[i];
    movl i_afisare, %ebx
    leal v, %edi
    movl (%edi, %ebx, 4), %eax
    movl %eax, descriptor_afisare

    # inceput_afisare = i;
    movl i_afisare, %eax
    movl %eax, inceput_afisare

et_if_afisare_2:
    # sfarsit_afisare = i;
    movl i_afisare, %eax
    movl %eax, sfarsit_afisare

et_if_afisare_1:
    ## if (inceput_afisare != -1)
    movl inceput_afisare, %eax
    cmpl $-1, %eax
    je et_for_afisare_1_increment

    ## if (i == dimensiune_maxima - 1 || v[i] != v[i + 1])
    movl dimensiune_maxima, %eax
    decl %eax
    cmpl %eax, i_afisare
    je et_if_afisare_3

    movl i_afisare, %eax
    leal v, %edi
    movl %eax, %edx
    incl %edx
    movl (%edi, %eax, 4), %ecx
    cmpl (%edi, %edx, 4), %ecx
    jne et_if_afisare_3

    jmp et_for_afisare_1_increment

et_if_afisare_3:
    # cout << descriptor_afisare << ": (" << inceput_afisare << ", " << sfarsit_afisare << ")" << endl;
    pushl sfarsit_afisare
    pushl inceput_afisare
    pushl descriptor_afisare
    pushl $format_printf_afisare
    call printf
    popl %eax
    popl %eax
    popl %eax
    popl %eax

    # inceput_afisare = -1;
    movl $-1, inceput_afisare

et_for_afisare_1_increment:
    movl i_afisare, %eax
    incl %eax
    movl %eax, i_afisare
    jmp et_for_afisare_1

et_for_afisare_1_end:
    jmp et_numar_operatii

et_add:
    # cin >> numar_fisiere_add;
    pushl $numar_fisiere_add
    pushl $format_scanf
    call scanf
    popl %eax
    popl %eax

et_while_add:
    # while (numar_fisiere_add)
    movl numar_fisiere_add, %eax
    cmpl $0, %eax
    je et_numar_operatii

    # cin >> descriptor_add;
    pushl $descriptor_add
    pushl $format_scanf
    call scanf
    popl %eax
    popl %eax

    # cin >> dimensiune_fisier_add;
    pushl $dimensiune_fisier_add
    pushl $format_scanf
    call scanf
    popl %eax
    popl %eax

    # dimensiune_fisier_add = (dimensiune_fisier_add + 7) / 8;
    movl dimensiune_fisier_add, %eax
    addl $7, %eax
    movl $8, %ebx
    xorl %edx, %edx
    divl %ebx
    movl %eax, dimensiune_fisier_add

    # iesire_add = 0;
    movl $0, iesire_add

    ## if (dimensiune_fisier_add <= 1)
    movl dimensiune_fisier_add, %eax
    cmpl $1, %eax
    jg et_for_add_1_inceput

    # cout << descriptor_add << ": (0, 0)" << endl;
    pushl descriptor_add
    pushl $format_printf_add_case_zero
    call printf
    popl %eax
    popl %eax

    # numar_fisiere_add--;
    movl numar_fisiere_add, %eax
    decl %eax
    movl %eax, numar_fisiere_add

    # continue;
    jmp et_while_add

et_for_add_1_inceput:
# for (i = 0; i < dimensiune_maxima; i++)
    movl $0, i_add
et_for_add_1:
    movl i_add, %eax
    cmpl dimensiune_maxima, %eax
    jge et_for_add_1_end

    ## if (iesire_add == 0)
    movl iesire_add, %eax
    cmpl $0, %eax
    jne et_for_add_1_end

    ## if (v[i] == 0)
    movl i_add, %eax
    leal v, %edi
    movl (%edi, %eax, 4), %ebx
    cmpl $0, %ebx
    jne et_for_add_1_increment

    # ok_add = 0;
    movl $0, ok_add

    ## if (i + dimensiune_fisier_add > dimensiune_maxima)
    movl i_add, %eax
    addl dimensiune_fisier_add, %eax
    cmpl dimensiune_maxima, %eax
    jle et_for_add_2_inceput

    # cout << descriptor_add << ": (0, 0)" << endl;
    pushl descriptor_add
    pushl $format_printf_add_case_zero
    call printf
    popl %eax
    popl %eax

    # iesire_add = 1;
    movl $1, iesire_add

    # break;
    jmp et_for_add_1_end

et_for_add_2_inceput:
    # for (j = i; j < i + dimensiune_fisier_add; j++)
    movl i_add, %eax
    movl %eax, j_add
et_for_add_2:
    movl j_add, %eax
    movl i_add, %ebx
    addl dimensiune_fisier_add, %ebx
    cmpl %ebx, %eax
    jge et_for_add_2_end

    ## if (v[j] != 0)
    movl j_add, %eax
    leal v, %edi
    movl (%edi, %eax, 4), %ebx
    cmpl $0, %ebx
    je et_for_add_2_increment

    # ok_add = 1;
    movl $1, ok_add
    jmp et_for_add_2_end

et_for_add_2_increment:
    movl j_add, %eax
    incl %eax
    movl %eax, j_add
    jmp et_for_add_2

et_for_add_2_end:
    ## if (ok_add == 0)
    movl ok_add, %eax
    cmpl $0, %eax
    jne et_for_add_1_increment

    # for (j = i; j < i + dimensiune_fisier; j++)
    movl i_add, %eax
    movl %eax, j_add
et_for_add_3:
    movl j_add, %eax
    movl i_add, %ebx
    addl dimensiune_fisier_add, %ebx
    cmpl %ebx, %eax
    jge et_for_add_3_end

    # v[j] = descriptor;
    movl descriptor_add, %eax
    movl j_add, %ebx
    leal v, %edi
    movl %eax, (%edi, %ebx, 4)

et_for_add_3_increment:
    movl j_add, %eax
    incl %eax
    movl %eax, j_add
    jmp et_for_add_3

et_for_add_3_end:
    # cout << descriptor_add << ": (" << i_add << ", " << i_add + dimensiune_fisier_add - 1 << ")" << endl;
    movl i_add, %eax
    addl dimensiune_fisier_add, %eax
    decl %eax
    pushl %eax
    pushl i_add
    pushl descriptor_add
    pushl $format_printf_add
    call printf
    popl %eax
    popl %eax
    popl %eax
    popl %eax

    # iesire_add = 1;
    movl $1, iesire_add

et_for_add_1_increment:
    movl i_add, %eax
    incl %eax
    movl %eax, i_add
    jmp et_for_add_1

et_for_add_1_end:
    ## if (iesire_add == 0)
    movl iesire_add, %eax
    cmpl $0, %eax
    jne et_if_add

    # cout << descriptor_add << ": (0, 0)" << endl;
    pushl descriptor_add
    pushl $format_printf_add_case_zero
    call printf
    popl %eax
    popl %eax

et_if_add:
    # numar_fisiere_add--;
    movl numar_fisiere_add, %eax
    decl %eax
    movl %eax, numar_fisiere_add
    jmp et_while_add

et_get:
    # cin >> descriptor_get;
    pushl $descriptor_get
    pushl $format_scanf
    call scanf
    popl %eax
    popl %eax

    # inceput_get = -1
    movl $-1, inceput_get

    # sfarsit_get = 0
    movl $0, sfarsit_get

    # for (i = 0; i < dimensiune_maxima; i++)
    movl $0, i_get
et_for_get_1:
    movl i_get, %eax
    cmpl dimensiune_maxima, %eax
    jge et_for_get_1_end

    ## if (v[i] == descriptor_get)
    movl i_get, %eax
    leal v, %edi
    movl (%edi, %eax, 4), %ebx
    cmpl descriptor_get, %ebx
    jne et_for_get_1_increment

    ## if (inceput_get == -1)
    movl inceput_get, %eax
    cmpl $-1, %eax
    jne et_if_get_1

    # inceput_get = i;
    movl i_get, %eax
    movl %eax, inceput_get

et_if_get_1:
    # sfarsit_get = i;
    movl i_get, %eax
    movl %eax, sfarsit_get

et_for_get_1_increment:
    movl i_get, %eax
    incl %eax
    movl %eax, i_get
    jmp et_for_get_1

et_for_get_1_end:
    ## if (inceput_get == -1)
    movl inceput_get, %eax
    cmpl $-1, %eax
    jne et_if_get_2

    # inceput_get = 0;
    movl $0, inceput_get

et_if_get_2:
    # cout << "(" << inceput_get << ", " << sfarsit_get << ")" << endl;
    pushl sfarsit_get
    pushl inceput_get
    pushl $format_printf_get
    call printf
    popl %eax
    popl %eax
    popl %eax
    jmp et_numar_operatii

et_delete:
    # cin >> descriptor_delete;
    pushl $descriptor_delete
    pushl $format_scanf
    call scanf
    popl %eax
    popl %eax

    # inceput_delete = -1
    movl $-1, inceput_delete

    # sfarsit_delete = 0
    movl $0, sfarsit_delete

    # for (i = 0; i < dimensiune_maxima; i++)
    movl $0, i_delete
et_for_delete_1:
    movl i_delete, %eax
    cmpl dimensiune_maxima, %eax
    jge et_for_delete_1_end

    ## if (v[i] == descriptor_delete)
    movl i_delete, %eax
    leal v, %edi
    movl (%edi, %eax, 4), %ebx
    cmpl descriptor_delete, %ebx
    jne et_for_delete_1_increment

    ## if (inceput_delete == -1)
    movl inceput_delete, %eax
    cmpl $-1, %eax
    jne et_if_delete_1

    # inceput_delete = i;
    movl i_delete, %eax
    movl %eax, inceput_delete

et_if_delete_1:
    # sfarsit_delete = i;
    movl i_delete, %eax
    movl %eax, sfarsit_delete

et_for_delete_1_increment:
    movl i_delete, %eax
    incl %eax
    movl %eax, i_delete
    jmp et_for_delete_1

et_for_delete_1_end:
    ## if (inceput_delete != -1)
    movl inceput_delete, %eax
    cmp $-1, %eax
    je et_for_delete_2_end

    # for (i = inceput_delete; i <= sfarsit_delete; i++)
    movl inceput_delete, %eax
    movl %eax, i_delete
et_for_delete_2:
    movl i_delete, %eax
    cmpl sfarsit_delete, %eax
    jg et_for_delete_2_end

    # v[i] = 0;
    movl $0, %eax
    movl i_delete, %ebx
    leal v, %edi
    movl %eax, (%edi, %ebx, 4)

et_for_delete_2_increment:
    movl i_delete, %eax
    incl %eax
    movl %eax, i_delete
    jmp et_for_delete_2

et_for_delete_2_end:
    jmp et_afisare

et_defragmentation:
    # j = 0;
    movl $0, j_defragmentation

    # for (i = 0; i < dimensiune_maxima; i++)
    movl $0, i_defragmentation
et_for_defragmentation_0:
    movl i_defragmentation, %eax
    cmpl dimensiune_maxima, %eax
    jge et_for_defragmentation_0_end

    # v_defragmentation[i] = 0;
    movl $0, %eax
    movl i_defragmentation, %ebx
    leal v_defragmentation, %edi
    movl %eax, (%edi, %ebx, 4)

et_for_defragmentation_0_increment:
    movl i_defragmentation, %eax
    incl %eax
    movl %eax, i_defragmentation
    jmp et_for_defragmentation_0

et_for_defragmentation_0_end:
    # for (i = 0; i < dimensiune_maxima; i++)
    movl $0, i_defragmentation
et_for_defragmentation_1:
    movl i_defragmentation, %eax
    cmpl dimensiune_maxima, %eax
    jge et_for_defragmentation_1_end

    ## if (v[i])
    movl i_defragmentation, %eax
    leal v, %edi
    movl (%edi, %eax, 4), %ebx
    cmpl $0, %ebx
    je et_for_defragmentation_1_increment

    # v_defragmentation[j] = v[i];
    movl i_defragmentation, %eax
    leal v, %edi
    movl j_defragmentation, %ebx
    leal v_defragmentation, %esi
    movl (%edi, %eax, 4), %edx
    movl %edx, (%esi, %ebx, 4)

    # j++;
    movl j_defragmentation, %eax
    incl %eax
    movl %eax, j_defragmentation

et_for_defragmentation_1_increment:
    movl i_defragmentation, %eax
    incl %eax
    movl %eax, i_defragmentation
    jmp et_for_defragmentation_1

et_for_defragmentation_1_end:
    # for (i = 0; i < dimensiune_maxima; i++)
    movl $0, i_defragmentation
et_for_defragmentation_2:
    movl i_defragmentation, %eax
    cmpl dimensiune_maxima, %eax
    jge et_for_defragmentation_2_end

    # v[i] = v_defragmentation[i];
    movl i_defragmentation, %eax
    leal v_defragmentation, %esi
    leal v, %edi
    movl (%esi, %eax, 4), %edx
    movl %edx, (%edi, %eax, 4)

et_for_defragmentation_2_increment:
    movl i_defragmentation, %eax
    incl %eax
    movl %eax, i_defragmentation
    jmp et_for_defragmentation_2

et_for_defragmentation_2_end:
    jmp et_afisare

et_exit:
    push $0
    call fflush
    pop %eax

    # return 0
    mov $1, %eax
    xorl %ebx, %ebx
    int $0x80
