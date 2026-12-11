import QtQuick
import QtQuick.Controls
import QtQuick.Window
import QtQuick.Effects
import com.azusystem.azura

Window {
	id: window
	width: screen.width
	height: screen.height
    visible: true
    visibility: Window.FullScreen
    color: "black"

    readonly property bool isSoftwareRendered: GraphicsInfo.api === GraphicsInfo.Software
    property bool isOpeningAnimRunning: true

    AzuraBackend { id: backend }

    Item {
    	id: viewport
    	anchors.fill: parent

    	Behavior on scale {
    		NumberAnimation {
    			duration: 2000
    			easing: Easing.InExpo
    		}
    	}

    	Rectangle {
    		color: "#8B86EA"
    		anchors.fill: parent
	    	id: wallpaper
	    	z: -10

	    	Image {
	    		id: wallpaperImage
	    		source: "../assets/wallpaper.jpg"
	    		width: parent.width
	    		height: parent.height
	    		// y: screen.height * 0.4
	    		y: 0

	    		Rectangle {
	    			anchors.fill: parent
	    			gradient: Gradient {
	    				GradientStop { position: 0.00; color: "#8B86EA" }
	    				GradientStop { position: 0.30; color: "transparent" }
	    			}
	    		}
	    	}
    	}

    	Item {
    		anchors.fill: parent
    		opacity: 0.2

    		Image {
    			source: "../assets/fade.png"
    			width: window.width
    			height: window.height * 0.2
    			mirrorVertically: true
    		}

    		Image {
    			source: "../assets/fade.png"
    			width: window.width
    			height: window.height * 0.2
    			anchors.bottom: parent.bottom
    		}
    	}


    	Rectangle {
    		id: welcomePanel
    		width: 800
    		height: 707
    		anchors.centerIn: parent
    		color: "#CC0d0514"
    		border.color: "#33ffffff"
    		border.width: 1
    		scale: window.width / 1920
    		radius: 7
    		clip: true
    		opacity: 0

    		Rectangle {
    			width: 800
    			height: 707
    			anchors.centerIn: parent
    			radius: 7
    			clip: true
    			color: "transparent"
    			z: -1

    			// ShaderEffectSource {
    			//     id: bgBlurSrc
    			//     anchors.fill: parent
    			//     sourceItem: wallpaper
    			//     sourceRect: panel.mapToItem(viewport, 0, 0, panel.width, panel.height)
    			//     live: false
    			//     visible: false
    			// }

    			ShaderEffectSource {
    			    id: bgBlurSrc
    			    anchors.fill: parent
    			    sourceItem: wallpaper
    			    live: true
    			    visible: false
    			}


    			MultiEffect {
    			    source: bgBlurSrc
    			    // anchors.fill: viewport
    			    width: window.width
    			    height: window.height
    			    anchors.centerIn: parent
    			    blurEnabled: !isSoftwareRendered
    			    blurMax: 40
    			    blur: 1
    			    autoPaddingEnabled: false
    			    scale: 1920 / window.width
    			}
    		}

    		Column {
    			topPadding: 108
    			spacing: 20
    			anchors.fill: parent
    			Image {
    				source: "../assets/logo.png"
    				width: 165
    				height: 149
    				anchors.horizontalCenter: parent.horizontalCenter
    			}

    			Text {
    				id: welcomeText
    				text: "Welcome to AzuOS"
    				anchors.horizontalCenter: parent.horizontalCenter
    				font.pixelSize: 32
    				font.weight: Font.Medium
    				color: "white"
    				visible: isSoftwareRendered
    			}

    			MultiEffect {
    			    source: welcomeText
    			    width: welcomeText.width
    			    height: welcomeText.height
    				anchors.horizontalCenter: parent.horizontalCenter
    				visible: !isSoftwareRendered

    			    shadowEnabled: !isSoftwareRendered
    			    shadowColor: "white"
    			    shadowOpacity: 0.6
    			    blurMax: 50
    			    shadowBlur: 1
    			    shadowVerticalOffset: 0
    			    shadowHorizontalOffset: 0
    			}

    			Text {
    				text: "Please select an action to proceed with"
    				anchors.horizontalCenter: parent.horizontalCenter
    				font.pixelSize: 16
    				font.weight: Font.Light
    				color: "white"
    				opacity: 0.5
    			}

    			Row {
    				topPadding: 16
    				anchors.horizontalCenter: parent.horizontalCenter
    				spacing: 105

    				Button {
    					width: 194
    					height: 211
    					scale: down ? 0.95 : hovered ? 1.02 : 1.0
    					opacity: enabled ? 1.0 : 0.5
    					// enabled: !isOpeningAnimRunning
    					enabled: false
    					hoverEnabled: enabled

    					Behavior on scale {
    						NumberAnimation {
    							duration: 250
    							easing: Easing.OutQuart
    						}
    					}

    					Behavior on opacity {
    						NumberAnimation {
    							duration: 250
    							easing: Easing.OutQuart
    						}
    					}

    					background: Rectangle {
    						color: parent.down ? "#35000000" : parent.hovered ? "#05ffffff" : "#1F0d0514"
    						border.color: "#33ffffff"
    						border.width: 1
    						radius: 7

    						Behavior on color {
    							ColorAnimation {
    								duration: 250
    								easing: Easing.OutQuart
    							}
    						}


    						Column {
    							anchors.centerIn: parent

    							Image {
    								source: "../assets/icons/download.svg"
    								width: 85
    								height: 85
    								anchors.horizontalCenter: parent.horizontalCenter
    							}

    							Text {
    								text: "Install"
    								color: "white"
    								font.pixelSize: 20
    								font.weight: Font.Medium
    								anchors.horizontalCenter: parent.horizontalCenter
    							}

    							Text {
    								text: "Get Started"
    								color: "white"
    								font.pixelSize: 14
    								opacity: 0.5
    								anchors.horizontalCenter: parent.horizontalCenter
    							}
    						}
    					}
    				}    				
    				Button {
    					width: 194
    					height: 211
    					scale: down ? 0.95 : hovered ? 1.02 : 1.0
    					opacity: enabled ? 1.0 : 0.5
    					enabled: !isOpeningAnimRunning
    					hoverEnabled: enabled

    					Behavior on scale {
    						NumberAnimation {
    							duration: 250
    							easing: Easing.OutQuart
    						}
    					}

    					Behavior on opacity {
    						NumberAnimation {
    							duration: 250
    							easing: Easing.OutQuart
    						}
    					}

    					onClicked: {
    						viewport.scale = 1.67
    						fadeOverlay.opacity = 1
    					}

    					background: Rectangle {
    						color: parent.down ? "#35000000" : parent.hovered ? "#05ffffff" : "#1F0d0514"
    						border.color: "#33ffffff"
    						border.width: 1
    						radius: 7

    						Behavior on color {
    							ColorAnimation {
    								duration: 250
    								easing: Easing.OutQuart
    							}
    						}


    						Column {
    							anchors.centerIn: parent

    							Image {
    								source: "../assets/icons/usb.svg"
    								width: 85
    								height: 85
    								anchors.horizontalCenter: parent.horizontalCenter
    							}

    							Text {
    								text: "Live Boot"
    								color: "white"
    								font.pixelSize: 20
    								font.weight: Font.Medium
    								anchors.horizontalCenter: parent.horizontalCenter
    							}

    							Text {
    								text: "Try AzuOS"
    								color: "white"
    								font.pixelSize: 14
    								opacity: 0.5
    								anchors.horizontalCenter: parent.horizontalCenter
    							}
    						}
    					}
    				}
    			}
    		}

    	Text {
    		text: "Copyright @ AzuSystem 2026 - AzuOS v2026.12.10a\nhttps://github.com/AzuSystem"
    		color: "white"
    		opacity: 0.5
    		anchors.left: parent.left
    		anchors.bottom: parent.bottom
    		anchors.bottomMargin: 20
    		anchors.leftMargin: 20
    		font.pixelSize: 14
    	}

    	}

    	MultiEffect {
    	    source: welcomePanel
    	    anchors.fill: welcomePanel
    	    scale: welcomePanel.scale
    	    opacity: welcomePanel.opacity

    	    shadowEnabled: true
    	    shadowColor: "#000000"
    	    shadowOpacity: 0.5
    	    blurMax: 60
    	    shadowBlur: 1
    	    shadowVerticalOffset: 12
    	    shadowHorizontalOffset: 0
    	}

    }

    // Image {
    // 	anchors.fill: parent
    // 	source: "../assets/ref.png"
    // 	opacity: 0.2
    // }

    Rectangle {
    	id: fadeOverlay
    	anchors.fill: parent
    	color: "black"
    	z: 10
    	opacity: 1

    	SequentialAnimation {
	   		running: true

	    	NumberAnimation {
	    		target: fadeOverlay
	    		property: "opacity"
	    		from: 1
	    		to: 0
	    		duration: 2000
	    		easing: Easing.InOutQuart
	    	}

	    	ParallelAnimation {

		    	NumberAnimation {
		    		target: wallpaperImage
		    		property: "y"
		    		from: 0
		    		to: screen.height * 0.4
		    		duration: 3500
		    		easing: Easing.InOutQuart
		    	}

		    	NumberAnimation {
		    		target: welcomePanel
		    		property: "opacity"
		    		from: 0
		    		to: 1
		    		duration: 3000
		    		easing: Easing.InOutQuart
		    	}
		    }

		    onFinished: {
		    	isOpeningAnimRunning = false
		    }
	    }


    	Behavior on opacity {
    		NumberAnimation {
    			duration: 2200
    			easing: Easing.InOutQuart

    			onRunningChanged: {
    			    if ( !running && !isOpeningAnimRunning ) {
    					backend.startLive()
    				}
    			}
    		}
    	}
    }
}
