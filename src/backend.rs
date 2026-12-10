
/// The bridge definition for our QObject
#[cxx_qt::bridge]
pub mod qobject {

    unsafe extern "C++" {
        include!("cxx-qt-lib/qstring.h");
        /// An alias to the QString type
        type QString = cxx_qt_lib::QString;
    }

    extern "RustQt" {
        // The QObject definition
        // We tell CXX-Qt that we want a QObject class with the name MyObject
        // based on the Rust struct MyObjectRust.
        #[qobject]
        #[qml_element]
        type AzuraBackend = super::AzuraBackendRust;

        // Declare the invokable methods we want to expose on the QObject
        #[qinvokable]
        #[cxx_name = "startLive"]
        fn start_live(self: &AzuraBackend);
    }
}

use core::pin::Pin;
use cxx_qt_lib::QString;

use std::process::Command;
use std::os::unix::process::CommandExt;

#[derive(Default)]
pub struct AzuraBackendRust;

// /// The Rust struct for the QObject
// #[derive(Clone, Serialize)]
// struct AzuraBackend {}

impl qobject::AzuraBackend {
    pub fn start_live(&self) {
        // std::process::Command::new("exec")
        //     .arg("/usr/bin/azura-session-x11.sh")
        //     .spawn()
        //     .unwrap()

        let error = Command::new("/usr/bin/azura-session-x11.sh").exec();
        eprintln!("Failed to start Azura: {error}");
    }
}
