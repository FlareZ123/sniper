// Agent44: a deliberately restricted, fail-closed textual LRAT/RUP checker.
// Only positive RUP hints are supported. Negative RAT hints are rejected.
// A PASS means every retained derived clause was checked from the DIMACS
// clauses by reverse unit propagation, and the final addition is an active
// empty clause. This is not a Lean/kernel-certified checker.
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <sstream>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>

using Id = std::int64_t;
struct Parser {
  const std::string &s; std::size_t p=0;
  void ws() { while(p<s.size() && (s[p]==' '||s[p]=='\t'||s[p]=='\r')) ++p; }
  bool end() { ws(); return p==s.size(); }
  Id integer() {
    ws(); bool neg=false;
    if(p<s.size() && s[p]=='-') { neg=true; ++p; }
    if(p==s.size() || s[p]<'0' || s[p]>'9') throw std::runtime_error("expected integer");
    std::uint64_t x=0, lim=static_cast<std::uint64_t>(std::numeric_limits<Id>::max());
    while(p<s.size() && s[p]>='0' && s[p]<='9') {
      unsigned d=s[p++]-'0';
      if(x>(lim-d)/10) throw std::runtime_error("integer overflow");
      x=10*x+d;
    }
    if(p<s.size() && s[p]!=' ' && s[p]!='\t' && s[p]!='\r')
      throw std::runtime_error("invalid token suffix");
    return neg ? -static_cast<Id>(x) : static_cast<Id>(x);
  }
};

struct Checker {
  int vars=0; Id initial=0, last_id=0, final_empty=0;
  std::unordered_map<Id,std::vector<int>> clauses;
  std::vector<std::int8_t> values;
  std::vector<std::uint64_t> stamps;
  std::uint64_t stamp=0, line=0, additions=0, deletion_lines=0,
      deleted=0, hints=0, units=0, conflicts=0, tautologies=0;
  bool last_was_empty=false;

  int literal(Id x) const {
    if(x==0 || x>vars || x < -static_cast<Id>(vars))
      throw std::runtime_error("literal outside declared DIMACS variables");
    return static_cast<int>(x);
  }
  static void normalize(std::vector<int>& c) {
    std::sort(c.begin(),c.end());
    c.erase(std::unique(c.begin(),c.end()),c.end());
  }
  int val(int lit) const {
    int v=lit<0?-lit:lit;
    if(stamps[v]!=stamp) return 0;
    return lit>0?values[v]:-values[v];
  }
  void set_true(int lit) {
    int v=lit<0?-lit:lit;
    stamps[v]=stamp; values[v]=lit>0?1:-1;
  }

  void read_cnf(const std::string& path) {
    std::ifstream in(path); if(!in) throw std::runtime_error("cannot open CNF");
    std::string s; bool header=false; Id declared=0; std::vector<int> pending;
    std::uint64_t cnf_line=0;
    while(std::getline(in,s)) {
      ++cnf_line; Parser p{s}; p.ws();
      if(p.end() || s[p.p]=='c') continue;
      if(s[p.p]=='p') {
        if(header || initial || !pending.empty()) throw std::runtime_error("duplicate or misplaced DIMACS header");
        std::istringstream h(s.substr(p.p)); std::string a,b,extra; Id nv,nc;
        if(!(h>>a>>b>>nv>>nc) || a!="p" || b!="cnf" || nv<0 || nv>100000000 || nc<0 || (h>>extra))
          throw std::runtime_error("invalid DIMACS header");
        vars=static_cast<int>(nv); declared=nc; header=true; continue;
      }
      if(!header) throw std::runtime_error("CNF literals precede header");
      while(!p.end()) {
        Id x=p.integer();
        if(x) pending.push_back(literal(x));
        else {
          normalize(pending); clauses.emplace(++initial,std::move(pending)); pending.clear();
          if(initial>declared) throw std::runtime_error("too many DIMACS clauses");
        }
      }
    }
    if(!in.eof()) throw std::runtime_error("CNF read error");
    if(!header || !pending.empty() || initial!=declared) throw std::runtime_error("incomplete DIMACS input");
    last_id=initial; values.assign(vars+1,0); stamps.assign(vars+1,0);
  }

  void read_proof(const std::string& path) {
    std::ifstream in(path); if(!in) throw std::runtime_error("cannot open LRAT");
    std::string s;
    while(std::getline(in,s)) {
      ++line; Parser p{s}; p.ws();
      if(p.end() || s[p.p]=='c') continue;
      Id id=p.integer(); if(id<=0) throw std::runtime_error("nonpositive LRAT record identifier");
      p.ws();
      if(p.p<s.size() && s[p.p]=='d') {
        ++p.p;
        if(p.p<s.size() && s[p.p]!=' ' && s[p.p]!='\t' && s[p.p]!='\r')
          throw std::runtime_error("invalid deletion token");
        ++deletion_lines;
        while(true) {
          Id x=p.integer(); if(x==0) break;
          if(x<0) throw std::runtime_error("negative deletion identifier");
          auto it=clauses.find(x);
          if(it==clauses.end()) throw std::runtime_error("deletion of unknown or inactive clause");
          clauses.erase(it); ++deleted;
        }
        if(!p.end()) throw std::runtime_error("trailing deletion tokens");
        // The leading id on a deletion is a record label, not a clause
        // addition. Only the listed active clause ids affect the database.
        continue;
      }
      if(id<=last_id || clauses.count(id)) throw std::runtime_error("addition identifier is not fresh and increasing");
      std::vector<int> candidate;
      while(true) { Id x=p.integer(); if(!x) break; candidate.push_back(literal(x)); }
      normalize(candidate);
      if(++stamp==0) throw std::runtime_error("assignment stamp overflow");
      bool conflict=false, taut=false;
      for(int lit:candidate) {
        if(val(-lit)==-1) { conflict=true; taut=true; }
        else set_true(-lit);
      }
      std::uint64_t local_hints=0;
      while(true) {
        Id hint=p.integer(); if(!hint) break;
        if(hint<0) throw std::runtime_error("UNSUPPORTED_RAT: negative proof hint");
        if(conflict) throw std::runtime_error("hint occurs after an already established conflict");
        auto it=clauses.find(hint);
        if(it==clauses.end()) throw std::runtime_error("hint references unknown or inactive clause");
        ++hints; ++local_hints;
        unsigned open=0; int unit=0;
        for(int lit:it->second) {
          int v=val(lit);
          if(v==1) throw std::runtime_error("hint clause is satisfied, not unit or conflicting");
          if(v==0) { ++open; unit=lit; }
        }
        if(open>1) throw std::runtime_error("hint clause is not unit or conflicting");
        if(open==0) { conflict=true; ++conflicts; }
        else { set_true(unit); ++units; }
      }
      if(!p.end()) throw std::runtime_error("trailing addition tokens");
      if(!conflict) throw std::runtime_error("RUP hints do not derive a conflict");
      if(taut) ++tautologies;
      last_id=id; last_was_empty=candidate.empty();
      if(last_was_empty) final_empty=id;
      clauses.emplace(id,std::move(candidate)); ++additions;
    }
    if(!in.eof()) throw std::runtime_error("LRAT read error");
    auto it=clauses.find(final_empty);
    if(!additions || !last_was_empty || !final_empty || it==clauses.end() || !it->second.empty())
      throw std::runtime_error("no active empty clause as final addition");
  }
};

static std::string quoted(const std::string& s) {
  std::string out="\"";
  for(char c:s) { if(c=='\\'||c=='\"') out+='\\'; if(c=='\n') out+="\\n"; else out+=c; }
  return out+'\"';
}
int main(int argc,char** argv) {
  if(argc!=3) { std::cerr<<"usage: replay_lrat_rup44 INPUT.cnf PROOF.lrat\n"; return 2; }
  Checker c; auto start=std::chrono::steady_clock::now();
  try { c.read_cnf(argv[1]); c.read_proof(argv[2]); }
  catch(const std::exception& e) {
    std::cout<<"{\"status\":\"REJECT\",\"proof_line\":"<<c.line<<",\"reason\":"<<quoted(e.what())<<"}\n";
    return 1;
  }
  double sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
  std::cout<<"{\"status\":\"PASS_RUP_EMPTY\",\"variables\":"<<c.vars
    <<",\"input_clauses\":"<<c.initial<<",\"proof_lines\":"<<c.line
    <<",\"additions\":"<<c.additions<<",\"deletion_lines\":"<<c.deletion_lines
    <<",\"deleted_clauses\":"<<c.deleted<<",\"positive_hints\":"<<c.hints
    <<",\"unit_assignments\":"<<c.units<<",\"hint_conflicts\":"<<c.conflicts
    <<",\"tautological_additions\":"<<c.tautologies<<",\"final_empty_clause_id\":"<<c.final_empty
    <<",\"active_clauses\":"<<c.clauses.size()<<",\"seconds\":"<<sec<<"}\n";
}
