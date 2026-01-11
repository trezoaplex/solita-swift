import Foundation
import Trezoa

class Provider {
    let trezoa: Trezoa
    init(trezoa: Trezoa, wallet: Wallet) {
        self.trezoa = trezoa
    }

    func send(
        tx: TransactionInstruction,
        signers: [Account]?,
        opts: RequestConfiguration?
    ) {

    }

    func sendAll(
        reqs: [SendTxRequest],
        opts: RequestConfiguration?
    ) {

    }

    func simulate(
        tx: TransactionInstruction,
        signers: [Account]?,
        opts: RequestConfiguration?
    ) {

    }
}

protocol Wallet {
    func signTransaction(tx: TransactionInstruction) -> TransactionInstruction
    func signAllTransactions(txs: [TransactionInstruction]) -> [TransactionInstruction]
    var publicKey: PublicKey { get }
}

struct SendTxRequest {
  let tx: TransactionInstruction
  let signers: [Account]
}
