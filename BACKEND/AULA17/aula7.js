const fs = require()
const path = 

function salvarMaquinas(maquinas) {
    fs.writeFileSync(lista, JSON.stringify(maquinas))
}

//Ativar a trava de segurança do ID 
function atualizarMaquina(id, dadosAtualizados) {
    const maquinas = carregarDados();
    const indice = maquinas.findIndex((m) => m.id === id);

    if (indice === -1) {
        console.warn(`[AVISO] Maquina com ID ${id} nao foi encontrada.`);
        return false;
    }
    //Trava:
    if ('id' in dadosAtualizados && dadosAtualizados.id !== id) {
        console.warn("[SEGURANÇA Tentativa de alterar o ID bloqueada. O ID original foi mantido.");
        delete dadosAtualizados.id;
    }

    //Mesclar dados atualizados com antigos
    maquinas[indice] = {
        ...maquinas[indice], //estes 3 pontinhos ainda não entendi
        ...dadosAtualizados
    };
    salvarMaquinas(maquinas);
    console.log(`[SUCESSO] Maquina ID ${id} atuzalizada com sucesso`),
    maquinas[indice];
    return true;

}
console.log("Teste de atuazalicao seguro")
atualizarMaquina(3, {
    setor: "Estampagem Pesada",
    status: "manutecao",
    id: 888
});
