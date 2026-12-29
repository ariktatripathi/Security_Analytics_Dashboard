CREATE DATABASE security_analytics;
USE security_analytics;
SET GLOBAL local_infile = 1;
USE security_analytics;

DROP TABLE IF EXISTS network_logs;

CREATE TABLE network_logs (
    id INT, dur DOUBLE, proto VARCHAR(20), service VARCHAR(20), state VARCHAR(20),
    spkts INT, dpkts INT, sbytes INT, dbytes INT, rate DOUBLE,
    sttl INT, dttl INT, sload DOUBLE, dload DOUBLE, sloss INT, dloss INT,
    sinpkt DOUBLE, dinpkt DOUBLE, sjit DOUBLE, djit DOUBLE,
    swin INT, stcpb BIGINT, dtcpb BIGINT, dwin INT,
    tcprtt DOUBLE, synack DOUBLE, ackdat DOUBLE,
    smean INT, dmean INT, trans_depth INT, response_body_len INT,
    ct_srv_src INT, ct_state_ttl INT, ct_dst_ltm INT, ct_src_dport_ltm INT,
    ct_dst_sport_ltm INT, ct_dst_src_ltm INT, is_ftp_login INT, ct_ftp_cmd INT,
    ct_flw_http_mthd INT, ct_src_ltm INT, ct_srv_dst INT, is_sm_ips_ports INT,
    attack_cat VARCHAR(50), label INT
);
SET GLOBAL local_infile = 1;

 SELECT COUNT(*) FROM network_logs;
 CREATE OR REPLACE VIEW vw_attack_summary AS
SELECT 
    attack_cat,
    label,
    COUNT(*) AS total_events,
    ROUND(AVG(sbytes), 2) AS avg_source_bytes,
    ROUND(AVG(dbytes), 2) AS avg_dest_bytes,
    ROUND(AVG(dur), 4) AS avg_duration
FROM network_logs
GROUP BY attack_cat, label
ORDER BY total_events DESC;
CREATE OR REPLACE VIEW vw_protocol_threats AS
SELECT 
    proto,
    service,
    attack_cat,
    COUNT(*) AS attack_count
FROM network_logs
WHERE label = 1
GROUP BY proto, service, attack_cat
ORDER BY attack_count DESC;
CREATE OR REPLACE VIEW vw_high_volume_anomalies AS
SELECT 
    id, proto, service, state, sbytes, dbytes, rate, attack_cat
FROM network_logs
WHERE label = 1 AND (sbytes > 5000 OR dbytes > 5000)
ORDER BY sbytes DESC
LIMIT 500;
