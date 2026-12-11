//
//  SecondViewController.swift
//  Timer
//
//  Created by Diana Taran on 19.11.2026.
//

import UIKit

class SecondViewController: UIViewController {
    
    @IBOutlet weak var label: UILabel!
    
    @IBOutlet weak var label1: UILabel!
    
    @IBOutlet weak var label2: UILabel!
    
    var date1 = Date()
    var date2 = Date()
    var currentDate = Date()
    var timer = Timer()
    var savedTime = 0
    var isTimerRunning = false
    var time = 1
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        currentDate = date1
        label.text = dateString(date: date1)
        label1.text = dateString(date: date2)
        label2.text = dateString(date: currentDate)
    }
    
    @objc func countTime() {
        
        currentDate = currentDate.addingTimeInterval(TimeInterval(time * 3600))
        
        if currentDate >= date2 {
            currentDate = date2
            timer.invalidate()
            isTimerRunning = false
        }
        label2.text = dateString(date: currentDate)
    }
    
    @IBAction func startTimer(_ sender: Any) {
        
        if isTimerRunning {
            time += 1
            return
        }
        
        timer = Timer.scheduledTimer(timeInterval: 0.1, target: self, selector: #selector(countTime), userInfo: nil, repeats: true)
       isTimerRunning = true
    }
    
    @IBAction func stopTimer(_ sender: Any) {
        
        timer.invalidate()
        isTimerRunning = false
        
    }
    
    
    @IBAction func restartTimer(_ sender: Any) {
        
        timer.invalidate()
        isTimerRunning = false
        currentDate = date1
        label2.text = dateString(date: currentDate)
        
    }
    
    func timeString(time: Int) -> String {
       let hour = time / 3600
       let minute = time / 60 % 60
       let second = time % 60

       // return formated string
       return String(format: "%02i:%02i:%02i", hour, minute, second)
   }
    
    func dateString(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMMM yyyy, EEE HH:mm"
        return formatter.string(from: date)
    }
    

}
