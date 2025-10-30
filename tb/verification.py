
def s8(s_in):
    if s_in==0:
        s_out=8
    elif s_in==1:
        s_out=7    
    elif s_in==2:
        s_out=14   
    elif s_in==3:
        s_out=5
    elif s_in==4:
        s_out=15
    elif s_in==5:
        s_out=13
    elif s_in==6:
        s_out=0
    elif s_in==7:
        s_out=6
    elif s_in==8:
        s_out=11
    elif s_in==9:
        s_out=12
    elif s_in==10:
        s_out=9
    elif s_in==11:
        s_out=10 
    elif s_in==12:
        s_out=2
    elif s_in==13:
        s_out=4 
    elif s_in==14:
        s_out=1 
    elif s_in==15:
        s_out=3 
    return s_out

def s9(s_in):
    if s_in==0:
        s_out=11
    elif s_in==1:
        s_out=5   
    elif s_in==2:
        s_out=15   
    elif s_in==3:
        s_out=0
    elif s_in==4:
        s_out=7
    elif s_in==5:
        s_out=2
    elif s_in==6:
        s_out=9
    elif s_in==7:
        s_out=13
    elif s_in==8:
        s_out=4
    elif s_in==9:
        s_out=8
    elif s_in==10:
        s_out=1
    elif s_in==11:
        s_out=12 
    elif s_in==12:
        s_out=14
    elif s_in==13:
        s_out=10
    elif s_in==14:
        s_out=3
    elif s_in==15:
        s_out=6 
    return s_out

def Key_Scheduling(Key):
    print("Key Scheduling")
    Key_RAM = [None] * 32
    Key_RAM[0] = (Key & ( (2**32-1) << 48)) >> 48
    for count in range(1,32,1):
        print("*****  Round ",count,"  *****")
        print("Initial Key:"+ hex(Key).rjust(36))
        ## Circular Shift ##
        # Key_LEFT is the 29 leftmost bits
        # Key_RIGHT is the 80-29 rightmost bits
        Key_LEFT =  (Key & ( (2**29-1) << 51)) >> 51
        Key_RIGHT = (Key & ( (2**51-1) <<  0)) >> 0
        Key = Key_RIGHT*(2**29) + Key_LEFT
        print("Key after rotation:"+ hex(Key).rjust(29))
        ## S_boxes ##
        Key_s9 = s9( (Key &  ((2**4-1) << 76)) >> 76)
        Key_s8 = s8( (Key &  ((2**4-1) << 72)) >> 72)
        mask_for_s89 = ((2**4-1) << 76) + ((2**4-1) << 72)
        not_mask_for_s89 = (2**80-1) ^ mask_for_s89
        Key = Key & not_mask_for_s89
        Key = Key + (Key_s8<<72) + (Key_s9<<76)
        print("Key after S-boxes:" + hex(Key).rjust(30))
        ## XOR with Counter ##
        Key = Key ^ (count<<46)
        print("Key after XOR:"+ hex(Key).rjust(34))
        ## Write result in RAM ##
        Key_RAM[count] = (Key & ( (2**32-1) << 48)) >> 48
        print("Round Subkey:"+ hex((Key & ( (2**32-1) << 48)) >> 48).rjust(23))
    return Key_RAM

def s0(s_in):
    if s_in==0:
        s_out=14
    elif s_in==1:
        s_out=9   
    elif s_in==2:
        s_out=15    
    elif s_in==3:
        s_out=0
    elif s_in==4:
        s_out=13
    elif s_in==5:
        s_out=4
    elif s_in==6:
        s_out=10
    elif s_in==7:
        s_out=11
    elif s_in==8:
        s_out=1
    elif s_in==9:
        s_out=2
    elif s_in==10:
        s_out=8
    elif s_in==11:
        s_out=3 
    elif s_in==12:
        s_out=7 
    elif s_in==13:
        s_out=6 
    elif s_in==14:
        s_out=12 
    elif s_in==15:
        s_out=5
    return s_out

def s1(s_in):
    if s_in==0:
        s_out=4
    elif s_in==1:
        s_out=11    
    elif s_in==2:
        s_out=14   
    elif s_in==3:
        s_out=9
    elif s_in==4:
        s_out=15
    elif s_in==5:
        s_out=13
    elif s_in==6:
        s_out=0
    elif s_in==7:
        s_out=10
    elif s_in==8:
        s_out=7
    elif s_in==9:
        s_out=12
    elif s_in==10:
        s_out=5
    elif s_in==11:
        s_out=6 
    elif s_in==12:
        s_out=2 
    elif s_in==13:
        s_out=8 
    elif s_in==14:
        s_out=1 
    elif s_in==15:
        s_out=3 
    return s_out

def s2(s_in):
    if s_in==0:
        s_out=1
    elif s_in==1:
        s_out=14    
    elif s_in==2:
        s_out=7   
    elif s_in==3:
        s_out=12
    elif s_in==4:
        s_out=15
    elif s_in==5:
        s_out=13
    elif s_in==6:
        s_out=0
    elif s_in==7:
        s_out=6
    elif s_in==8:
        s_out=11
    elif s_in==9:
        s_out=5
    elif s_in==10:
        s_out=9
    elif s_in==11:
        s_out=3 
    elif s_in==12:
        s_out=2 
    elif s_in==13:
        s_out=4 
    elif s_in==14:
        s_out=8 
    elif s_in==15:
        s_out=10 
    return s_out

def s3(s_in):
    if s_in==0:
        s_out=7
    elif s_in==1:
        s_out=6    
    elif s_in==2:
        s_out=8    
    elif s_in==3:
        s_out=11
    elif s_in==4:
        s_out=0
    elif s_in==5:
        s_out=15
    elif s_in==6:
        s_out=3
    elif s_in==7:
        s_out=14
    elif s_in==8:
        s_out=9
    elif s_in==9:
        s_out=10
    elif s_in==10:
        s_out=12
    elif s_in==11:
        s_out=13
    elif s_in==12:
        s_out=5
    elif s_in==13:
        s_out=2 
    elif s_in==14:
        s_out=4 
    elif s_in==15:
        s_out=1 
    return s_out

def s4(s_in):
    if s_in==0:
        s_out=14
    elif s_in==1:
        s_out=5   
    elif s_in==2:
        s_out=15    
    elif s_in==3:
        s_out=0
    elif s_in==4:
        s_out=7
    elif s_in==5:
        s_out=2
    elif s_in==6:
        s_out=12
    elif s_in==7:
        s_out=13
    elif s_in==8:
        s_out=1
    elif s_in==9:
        s_out=8
    elif s_in==10:
        s_out=4
    elif s_in==11:
        s_out=9 
    elif s_in==12:
        s_out=11 
    elif s_in==13:
        s_out=10
    elif s_in==14:
        s_out=6 
    elif s_in==15:
        s_out=3 
    return s_out

def s5(s_in):
    if s_in==0:
        s_out=2
    elif s_in==1:
        s_out=13    
    elif s_in==2:
        s_out=11   
    elif s_in==3:
        s_out=12
    elif s_in==4:
        s_out=15
    elif s_in==5:
        s_out=14
    elif s_in==6:
        s_out=0
    elif s_in==7:
        s_out=9
    elif s_in==8:
        s_out=7
    elif s_in==9:
        s_out=10
    elif s_in==10:
        s_out=6
    elif s_in==11:
        s_out=3 
    elif s_in==12:
        s_out=1 
    elif s_in==13:
        s_out=8 
    elif s_in==14:
        s_out=4 
    elif s_in==15:
        s_out=5 
    return s_out

def s6(s_in):
    if s_in==0:
        s_out=11
    elif s_in==1:
        s_out=9
    elif s_in==2:
        s_out=4    
    elif s_in==3:
        s_out=14
    elif s_in==4:
        s_out=0
    elif s_in==5:
        s_out=15
    elif s_in==6:
        s_out=10
    elif s_in==7:
        s_out=13
    elif s_in==8:
        s_out=6
    elif s_in==9:
        s_out=12
    elif s_in==10:
        s_out=5
    elif s_in==11:
        s_out=7 
    elif s_in==12:
        s_out=3 
    elif s_in==13:
        s_out=8 
    elif s_in==14:
        s_out=1 
    elif s_in==15:
        s_out=2 
    return s_out

def s7(s_in):
    if s_in==0:
        s_out=13
    elif s_in==1:
        s_out=10   
    elif s_in==2:
        s_out=15   
    elif s_in==3:
        s_out=0
    elif s_in==4:
        s_out=14
    elif s_in==5:
        s_out=4
    elif s_in==6:
        s_out=9
    elif s_in==7:
        s_out=11
    elif s_in==8:
        s_out=2
    elif s_in==9:
        s_out=1
    elif s_in==10:
        s_out=8
    elif s_in==11:
        s_out=3 
    elif s_in==12:
        s_out=7 
    elif s_in==13:
        s_out=5
    elif s_in==14:
        s_out=12 
    elif s_in==15:
        s_out=6
    return s_out

def round_function_f(X_i,K_i):
    ## XOR ##
    Y = X_i ^ K_i
    ## Divide Y in 4-bit words ##
    Y_0 = (Y & (15 << 0)) >> 0
    Y_1 = (Y & (15 << 4)) >> 4
    Y_2 = (Y & (15 << 8)) >> 8
    Y_3 = (Y & (15 << 12)) >> 12
    Y_4 = (Y & (15 << 16)) >> 16
    Y_5 = (Y & (15 << 20)) >> 20
    Y_6 = (Y & (15 << 24)) >> 24
    Y_7 = (Y & (15 << 28)) >> 28
    ## Apply S-box Functions ##
    Z_0 = s0(Y_0)
    Z_1 = s1(Y_1)
    Z_2 = s2(Y_2)
    Z_3 = s3(Y_3)
    Z_4 = s4(Y_4)
    Z_5 = s5(Y_5)
    Z_6 = s6(Y_6)
    Z_7 = s7(Y_7)
    ## Apply Diffusion Function ##
    U_7 = Z_6
    U_6 = Z_4
    U_5 = Z_7
    U_4 = Z_5
    U_3 = Z_2 
    U_2 = Z_0
    U_1 = Z_3
    U_0 = Z_1
    ## Gather 4 bit words in 1 ##
    U = U_0 + U_1*(2**4) + U_2*(2**8) + U_3*(2**12) + U_4*(2**16) + U_5*(2**20) + U_6*(2**24) + U_7*(2**28)
    return U

def Encryption_Algorithm(X_IN,Key_RAM):
    # RAM_index_tracersing = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,0]
    print("\n*****  Encryption  *****\n")
    X = X_IN
    X_up = (X &  ((2**32-1) << 32)) >> 32
    X_down = (X &  ((2**32-1) << 0)) >> 0
    for i in range(1,33,1):
        print("** Round ",i,"**")
        F = round_function_f(X_up,Key_RAM[i-1])
        X_down_rot = ((X_down &  ((2**8-1) << 24)) >> 24) + ( (X_down & (2**24-1)) << 8)
        X_down = X_up
        X_up = F ^ X_down_rot
        print("X :",hex(X_up),hex(X_down))
    ciphertext = (X_down << 32) + X_up
    print("Plaintext is :" + hex(X_IN).rjust(5))
    print("Ciphertext is :",hex(ciphertext))
    return ciphertext

def Decryption_Algorithm(X_IN,Key_RAM):
    print("\n*****  Decryption  *****\n")
    X = X_IN
    X_up = (X &  ((2**32-1) << 32)) >> 32
    X_down = (X &  ((2**32-1) << 0)) >> 0
    for i in range(32,0,-1):
        print("** Round ",i,"**")
        F = round_function_f(X_up,Key_RAM[i-1])
        X_xor = F ^ X_down
        X_down = X_up
        X_up = ((X_xor &  ((2**24-1) << 8)) >> 8) + ( (X_xor & (2**8-1)) << 24)
        print("X :",hex(X_up),hex(X_down))
    plaintext = (X_down << 32) + X_up
    print("Ciphertext is :" + hex(X_IN).rjust(5))
    print("Plaintext is :",hex(plaintext))
    return

def main():
    Key = 0x00000000000000000000
    # X_IN = 0x0000000000000000
    X_IN = 0xc218185308e75bcd
    Key_RAM = Key_Scheduling(Key)
    mode = 0 # 0: for decryption, 1: for encryption
    if mode:
        ciphertext = Encryption_Algorithm(X_IN,Key_RAM)
    else:
        plaintext = Decryption_Algorithm(X_IN,Key_RAM)
    print("Process Over")




if __name__ == "__main__":
    main()