#include <amxmodx>
#include <fakemeta>

#define PLUGIN "AntiDivulgacaoIP"
#define VERSION "1.0"
#define AUTHOR "SeuNome"

#define PREFIXCHAT "^3[^4CS RCT^3]"

new const g_banTime = 15 // tempo de banimento em minutos
new const szNameKey[] = "name";

// Função para verificar se o nome do jogador parece ser um endereço IP válido
bool:is_ip_like(const name[])
{
    new parts[4]
    new num_parts = sscanf(name, "%d.%d.%d.%d", parts[0], parts[1], parts[2], parts[3])
    
    if (num_parts == 4)
    {
        for (new i = 0; i < 4; i++)
        {
            if (parts[i] < 0 || parts[i] > 255)
                return false
        }
        return true
    }
    
    return false
}

public plugin_init()
{
    register_plugin(PLUGIN, VERSION, AUTHOR)
    
    register_clcmd("say", "CmdSay")
    register_clcmd("say_team", "CmdSay")
}

public CmdSay(id)
{
    if (!(get_user_flags(id) & ADMIN_LEVEL))
    {
        new message[191]
        read_args(message, charsmax(message))
        remove_quotes(message)
        
        if (is_ip_like(message))
        {
            client_print(id, print_chat, "%s ^1Você foi banido por divulgar IPs no seu nome.", PREFIXCHAT)
            server_cmd("amx_ban #%d %d Divulgação de IPs no nome", id, g_banTime)
            return PLUGIN_HANDLED
        }
    }
    return PLUGIN_CONTINUE
}
