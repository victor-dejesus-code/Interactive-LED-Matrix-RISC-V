.data

colors:.word 0x00FFFF00,0x00FF00FF,0x0000FFFF,0x00AAAAAA

stack: .word 0
stack_top:

.text

# colors register

la x27 , colors

# MATRIX LED 

li x20 LED_MATRIX_0_BASE

# DPAD

li x21 , D_PAD_0_UP

li x22 , D_PAD_0_DOWN 

li x23 , D_PAD_0_LEFT

li x24 , D_PAD_0_RIGHT

li x25 , 25  # row 25 ,  max down

li x26 , 35  # column 35  ,  max right



main:
    la sp , stack_top    # initialize stack for checkMove calls
    lw t0 , 12(x27)       # saving color grey in t0
    lw a3 , 1748(x20)     # saving original pixel color in a3
    sw t0 , 1748(x20)     # initializing grey cursor in the middle
    addi a0 , x20 , 1748  # argument0 contains the currentPos address 
    addi a4 , a0 , 0      # saving previous cursor position
    addi a1 , x0 , 13     # current row
    addi a2 , x0 , 18     # current column
    li s0 , 0             # initial Up pressed state
    li s1 , 0             # initial Down pressed state
    li s2 , 0             # initial Left pressed state
    li s3 , 0             # inital Right pressed state

    mainLoop:
        jal x1 , switches
        jal x1 ,checkMoveUp
        jal x1 , switches
        jal x1 ,checkMoveDown
        jal x1 , switches
        jal x1 , checkMoveLeft
        jal x1 , switches
        jal x1, checkMoveRight
        jal x1 , switches
        jal x0 , mainLoop  # this loop maintains the application running






checkMoveUp:
    addi sp , sp -4 # make space to store return address
    sw x1 , 0(sp)  # storing address
    lw t0 , 0(x21) # up value
    beq t0 , x0 , UpNotPressed # if equal currently is not pressed so no movement and update state to 0
    bne s0 , x0 , DoneCheckUp # if not equal means it was already pressed so do not move
    li s0 , 1 #  updated state , now is pressed
    jal x1 , moveUp  # here we can move because is was not pressed
    jal x0 , DoneCheckUp
    UpNotPressed:
    li s0 , 0   # updating state to not pressed
    DoneCheckUp:
    lw x1 , 0(sp)
    addi sp , sp 4
    jalr x0 , 0(x1)
    
    
    
checkMoveDown:
    addi sp , sp -4 # make space to store return address
    sw x1 , 0(sp)  # storing address
    lw t0 , 0(x22) # down value
    beq t0 , x0 , DownNotPressed # if equal currently is not pressed so no movement and update state to 0
    bne s1 , x0 , DoneCheckDown # if not equal means it was already pressed so do not move
    li s1 , 1 #  updated state , now is pressed
    jal x1 , moveDown  # here we can move because is was not pressed
    jal x0 , DoneCheckDown
    DownNotPressed:
    li s1 , 0   # updating state to not pressed
    DoneCheckDown:
    lw x1 , 0(sp)
    addi sp , sp 4
    jalr x0 , 0(x1)
    
    

checkMoveLeft:
    addi sp , sp -4 # make space to store return address
    sw x1 , 0(sp)  # storing address
    lw t0 , 0(x23) # left value
    beq t0 , x0 , LeftNotPressed # if equal currently is not pressed so no movement and update state to 0
    bne s2 , x0 , DoneCheckLeft # if not equal means it was already pressed so do not move
    li s2 , 1 #  updated state , now is pressed
    jal x1 , moveLeft  # here we can move because is was not pressed
    jal x0 , DoneCheckLeft
    LeftNotPressed:
    li s2 , 0   # updating state to not pressed
    DoneCheckLeft:
    lw x1 , 0(sp)
    addi sp , sp 4
    jalr x0 , 0(x1)
    
    
    
    

checkMoveRight:
    addi sp , sp -4 # make space to store return address
    sw x1 , 0(sp)  # storing address
    lw t0 , 0(x24) # right value
    beq t0 , x0 , RightNotPressed # if equal currently is not pressed so no movement and update state to 0
    bne s3 , x0 , DoneCheckRight # if not equal means it was already pressed so do not move
    li s3 , 1 #  updated state , now is pressed
    jal x1 , moveRight  # here we can move because is was not pressed
    jal x0 , DoneCheckRight
    RightNotPressed:
    li s3 , 0   # updating state to not pressed
    DoneCheckRight:
    lw x1 , 0(sp)
    addi sp , sp 4
    jalr x0 , 0(x1)
    
    

# moveUp(currentPos,currentRow)
moveUp:
    li t1 , 1
    bge t1,a1,DoneMoveUp # if the currentRow is equal to row 1 then branch out and do not move
    addi a0 , a0 , -140 # move one row up
    addi a1 , a1 , -1 # one row up
    DoneMoveUp:
    jalr x0 , 0(x1) # return
        
# moveDown(currentPos,currentRow)  
moveDown:
    bge a1,x25,DoneMoveDown # if the currentRow is equal to row 25 then branch out and do not move
    addi a0 , a0 , 140 # move one row down
    addi a1 , a1 ,1 # one row down
    DoneMoveDown:
    jalr x0 , 0(x1) # return

# moveLeft(currentPos, currentColumn)
moveLeft:
    li t1 , 1
    bge t1,a2,DoneMoveLeft # if the currentColumn is equal to row 1 then branch out and do not move
    addi a0 , a0 ,-4 # move one column left
    addi a2 , a2 ,-1 # one columen left
    DoneMoveLeft:
    jalr x0 , 0(x1) # return
    
# moveRight(currentPos, currentColumn)
moveRight:
    bge a2,x26,DoneMoveRight # if the currentColumn is equal to row 35 then branch out and do not move
    addi a0, a0 , 4 # move one column right
    addi a2 , a2 ,1 # one columen right
    DoneMoveRight:
    jalr x0 , 0(x1) # return


# SWITCHES

switches:

    # Direccion asignada a los switches
    li t0, SWITCHES_0_BASE

    # Guardamos el valor en memoria de t0 en t1
    lw t1, 0(t0)
    andi t2, t1, 15 # Mascara para que asi no cojamos los switches 4-7
    li t3, 0 # Borramos cualquier acumulacion para crear combinaciones nuevas

    beq a4, a0, sin_movimiento

    sw a3, 0(a4)
    lw a3, 0(a0)
    addi a4, a0, 0


sin_movimiento:
    bne t2, x0, con_color
    li t3, 0x00AAAAAA
    sw t3, 0(a0) # Mostramos gris sin modificar a3
    jalr x0, 0(x1)


con_color:

    andi t2, t1, 1
    beq t2, x0, no_borrador

    li t3, 0x00000000
    beq x0, x0, demostral_pixel


no_borrador:

    # Comprobamos si el switch 1 esta prendido
    andi t2, t1, 2
    beq t2, x0, no_rojo # Si no esta prendido brinca al no_rojo

    li t4, 0x00FF0000 # Guardamos el valor de rojo en t4
    or t3, t3, t4


no_rojo:

    # Repite los mismos pasos que el rojo, solo que con verde
    andi t2, t1, 4
    beq t2, x0, no_verde

    li t4, 0x0000FF00
    or t3, t3, t4


no_verde:

    # Repite los mismos pasos que el rojo y verde, solo que con azul
    andi t2, t1, 8
    beq t2, x0, demostral_pixel

    li t4, 0x000000FF
    or t3, t3, t4


demostral_pixel:

    # Sigue iterando por si hay cambios en el switch
    sw t3, 0(a0)    # Pintando el pixel actual
    addi a3, t3, 0 # Actualizamos nuestro color (t3) en a3 permanentemente

    jalr x0, 0(x1)