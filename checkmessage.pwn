/*
 * Script Name: Check Message
 * Created by: adam
 * Created on: 11 November 2025
 *
**/

public OnPlayerText(playerid, text[])    

    new ShortWords[][] = {"bg", "lwk", "bgo", "dngo", "gblok", "pntat"}; //kalian bisa menambahkan kata kata yang mau di disable disini
    new detectedWord[32];
    new found = 0;

    for(new i = 0; i < sizeof(ShortWords); i++)
    {
        if(strfind(text, ShortWords[i], true) != -1)  // buat cek apakah ada kata terlarang
        {
            format(ShortWords, sizeof(ShortWords), ShortWords[i]); 
            found = 1;  // untuk set jika variable ShortWords ditemukan
            break;      // Hentikan loop, cukup biar 1 kata yang ketemu
        }
    }

    
    if(found)   //jika ketemu
    {
        SendErrorMessage(playerid, "Kamu tidak bisa chat kata '%s' karena disingkat.", ShortWords);
        return 0; //block pesannya
    }