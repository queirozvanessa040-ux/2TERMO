const busca = require('./aula1')
function buscarPorId(maquinas, id) {
    const encontrada = maquinas.find((m) => m.id === id);
    return encontrada ?? null;
}

const lista = carregarDados();

const bucas1 = buscaPorId(lista, 2);
console.log("Busca ID 2:", busca1 ? busca1.nome :"Maquina nao encontrada.");

const busca2 = buscarPorId(lista, 99);
console.log("Busca ID 99:" busca2 ? busca2.nome : "Maquina nao encontrada.");

const dados = carregarDados();
console.log("Maquinas carregadas")

module.exports = {
    carregarDados,

}
    