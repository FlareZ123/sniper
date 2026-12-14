// Exact bounded signed-relation check for fixed Q=C4^2 colored configurations.
// Every arithmetic operation is an integer residue or F2 Gaussian elimination.
#include <algorithm>
#include <array>
#include <fstream>
#include <functional>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
using namespace std;

struct Rel { unsigned pos=0,neg=0; };
struct Option { unsigned x=0,y=0,mask=0,pos=0,neg=0,cost=0; };
struct Basis { unsigned lhs=0,rhs=0,comb=0; };

struct Check {
  unsigned D=0,N=0,budget=0;
  vector<vector<Option>> opts;
  array<Basis,32> bs{};
  vector<Rel> originals,certificate;
  unsigned long long relations=0;
  bool bad=false;
  vector<vector<unsigned>> classes;

  bool row(unsigned lhs,unsigned rhs,Rel rel) {
    ++relations;
    unsigned comb=0;
    while(lhs) {
      unsigned lead=31-__builtin_clz(lhs);
      if(!bs[lead].lhs) {
        unsigned id=originals.size();
        originals.push_back(rel);
        bs[lead]={lhs,rhs,comb|(1u<<id)};
        return true;
      }
      lhs^=bs[lead].lhs; rhs^=bs[lead].rhs; comb^=bs[lead].comb;
    }
    if(rhs) {
      certificate.push_back(rel);
      for(unsigned i=0;i<originals.size();++i) if((comb>>i)&1) certificate.push_back(originals[i]);
      bad=true;
      return false;
    }
    return true;
  }

  void generate(const vector<unsigned>& cl,unsigned vstart,unsigned pstart) {
    vector<Option> os;
    unsigned n=cl.size();
    function<void(unsigned,int,int,int,unsigned,unsigned,unsigned,unsigned)> rec;
    rec=[&](unsigned j,int sum,int x,int y,unsigned mask,unsigned pos,unsigned neg,unsigned cost) {
      if(j==n) {
        if(abs(sum)>1) return;
        if(sum>0) neg|=1u<<pstart;
        if(sum<0) pos|=1u<<pstart;
        cost+=abs(sum);
        if(cost>budget) return;
        os.push_back({unsigned((x%8+8)%8),unsigned((y%8+8)%8),mask,pos,neg,cost});
        return;
      }
      for(int s=-1;s<=1;++s) {
        unsigned pm=1u<<(pstart+j),vm=1u<<(vstart+j-1);
        rec(j+1,sum+s,x+s*int(cl[j]/4),y+s*int(cl[j]%4),mask^(s?vm:0),pos|(s>0?pm:0),neg|(s<0?pm:0),cost+(s!=0));
      }
    };
    rec(1,0,0,0,0,0,0,0);
    opts.push_back(move(os));
  }

  bool dfs(unsigned i,unsigned x,unsigned y,unsigned mask,unsigned pos,unsigned neg,unsigned cost) {
    if(i==opts.size()) {
      if(!(x%4) && !(y%4)) return row(mask,(x/4)|((y/4)<<1),{pos,neg});
      return true;
    }
    for(const auto& o:opts[i]) {
      if(cost+o.cost>budget) continue;
      if(!dfs(i+1,(x+o.x)%8,(y+o.y)%8,mask^o.mask,pos|o.pos,neg|o.neg,cost+o.cost)) return false;
    }
    return true;
  }

  bool run(unsigned b) {
    budget=b;
    for(const auto& cl:classes) {
      generate(cl,D,N);D+=cl.size()-1;N+=cl.size();
    }
    if(D!=7||N>14) throw runtime_error("invalid critical configuration");
    return dfs(0,0,0,0,0,0,0);
  }

  vector<unsigned> lift_bits() const {
    vector<unsigned> answer(D);
    for(unsigned i=0;i<D;++i) if(bs[i].lhs) {
      unsigned rhs=bs[i].rhs;
      for(unsigned j=0;j<i;++j) if((bs[i].lhs>>j)&1) rhs^=answer[j];
      answer[i]=rhs;
    }
    return answer;
  }
};

int main(int argc,char** argv) {
  if(argc<3) {cerr<<"usage: checker CASES BUDGET [CERTIFICATE]\n";return 2;}
  ifstream input(argv[1]);
  if(!input) return 2;
  unsigned budget=stoul(argv[2]);
  ofstream cert;
  if(argc>3) cert.open(argv[3]);
  string line;
  unsigned total=0,maxrows=0;
  unsigned long long relations=0;
  while(getline(input,line)) {
    istringstream in(line);unsigned c;in>>c;Check ck;
    for(unsigned i=0;i<c;++i) {unsigned n;in>>n;vector<unsigned> cl(n);for(auto& x:cl)in>>x;ck.classes.push_back(cl);}
    if(!in) throw runtime_error("bad case input");
    bool feasible=ck.run(budget);relations+=ck.relations;++total;
    if(feasible) {
      cout<<"{\"status\":\"FEASIBLE\",\"budget\":"<<budget<<",\"case\":"<<total<<",\"literal_case\":\""<<line<<"\",\"lift_bits\":[";
      auto bits=ck.lift_bits();for(unsigned i=0;i<bits.size();++i){if(i)cout<<",";cout<<bits[i];}
      cout<<"],\"relations_examined\":"<<relations<<"}\n";
      return 0;
    }
    maxrows=max(maxrows,unsigned(ck.certificate.size()));
    if(cert) {cert<<ck.certificate.size();for(auto r:ck.certificate)cert<<" "<<r.pos<<" "<<r.neg;cert<<"\n";}
  }
  cout<<"{\"status\":\"ALL_INFEASIBLE\",\"budget\":"<<budget<<",\"cases\":"<<total<<",\"relations_examined\":"<<relations<<",\"max_certificate_rows\":"<<maxrows<<"}\n";
}
