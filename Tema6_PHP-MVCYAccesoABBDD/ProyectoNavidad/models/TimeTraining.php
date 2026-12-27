<?php

class TimeTraining
{
    private $time_training_id;
    private $scramble;
    private $time_in_seconds;
    private $comments;
    private $penalty;
    private $registration_date;

    public function __construct($scramble, $time_in_seconds, $comments, $penalty, $registration_date)
    {
        $this->scramble = $scramble;
        $this->time_in_seconds = $time_in_seconds;
        $this->comments = $comments ?? null;
        $this->penalty = $penalty ?? "none";
        $this->registration_date = $registration_date;
    }

    public function getTime_training_id()
    {
        return $this->time_training_id;
    }

    public function setTime_training_id($time_training_id)
    {
        $this->time_training_id = $time_training_id;
        return $this;
    }

    public function getScramble()
    {
        return $this->scramble;
    }

    public function setScramble($scramble)
    {
        $this->scramble = $scramble;
        return $this;
    }

    public function getTime_in_seconds()
    {
        return $this->time_in_seconds;
    }

    public function setTime_in_seconds($time_in_seconds)
    {
        $this->time_in_seconds = $time_in_seconds;
        return $this;
    }

    public function getComments()
    {
        return $this->comments;
    }

    public function setComments($comments)
    {
        $this->comments = $comments;
        return $this;
    }

    public function getPenalty()
    {
        return $this->penalty;
    }

    public function setPenalty($penalty)
    {
        $this->penalty = $penalty;
        return $this;
    }

    public function getRegistration_date()
    {
        return $this->registration_date;
    }

    public function setRegistration_date($registration_date)
    {
        $this->registration_date = $registration_date;
        return $this;
    }
}