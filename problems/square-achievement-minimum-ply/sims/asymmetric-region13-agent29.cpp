// Agent29: exact asymmetric optimal-13 region lower certificate.
// Reuses the full-information weak minimax, with arbitrary quiet play.
#define main previous_region_main
#include "region13-agent29.cpp"
#undef main
#include <set>
bool branch(Game& g,int o,U p){g.P=p;g.Q=p;g.strong=false;g.quietFirst=false;++g.gen;return g.win(bit(40),bit(o),6,-1);}
int main(int argc,char**argv){
 Game g(20); int maxsize=argc>1?atoi(argv[1]):30;
 U M=0;for(int c:{4,20,22,31,40})for(int s=0;s<8;s++)M|=bit(g.tr(c,s));
 assert(pc(M)==17);vector<U> clauses;
 for(auto [o,a,b]:{array<int,3>{20,0,50},{21,0,74},{30,50,74},{48,23,62},{50,47,54}}){
  U e=bit(a)|bit(b);if(branch(g,o,all^e))return 2;
  cout<<"CUT "<<o<<" "<<a<<" "<<b<<" PASS"<<endl;
  for(int s=0;s<8;s++){U t=g.trans(e,s);if(find(clauses.begin(),clauses.end(),t)==clauses.end())clauses.push_back(t);}
 }
 assert(clauses.size()==36);
 vector<pair<int,int>> mat={{0,50},{2,21},{6,23},{8,48},{18,29},{26,33},{30,80},{32,72},{47,54},{51,62},{57,74},{59,78}};
 U V=0;for(auto [a,b]:mat){U t=bit(a)|bit(b);assert(!(t&(M|V)));assert(find(clauses.begin(),clauses.end(),t)!=clauses.end());V|=t;}
 assert(pc(V)==24);for(U e:clauses)assert(!(e&~V));
 vector<int> outside;for(int c=0;c<N;c++)if(!((M|V)&bit(c)))outside.push_back(c);assert(outside.size()==40);
 for(int size=29;size<=maxsize;size++){
  set<U> canon;uint64_t total=0;
  auto record=[&](U p){++total;for(int s=1;s<8;s++)if(g.trans(p,s)<p)return;canon.insert(p);};
  auto extend=[&](auto&&self,U p,int i,int k)->void{if(k==0){record(p);return;}for(int j=i;j<=int(outside.size())-k;j++)self(self,p|bit(outside[j]),j+1,k-1);};
  auto rec=[&](auto&&self,U p,int i)->void{if(pc(p)+12-i>size)return;if(i==12){for(U e:clauses)if(!(p&e))return;extend(extend,p,0,size-pc(p));return;}auto[a,b]=mat[i];self(self,p|bit(a),i+1);self(self,p|bit(b),i+1);self(self,p|bit(a)|bit(b),i+1);};
  rec(rec,M,0);
  cout<<"SIZE "<<size<<" total="<<total<<" canonical="<<canon.size()<<endl;
  assert(size!=29||canon.size()==6);assert(size!=30||canon.size()==108);
  array<uint64_t,N> counts{};uint64_t wins=0;
  for(U p:canon){bool lost=false;for(int o:{50,58})if(!branch(g,o,p)){counts[o]++;lost=true;break;}
   if(!lost)for(int o:g.order)if(o!=40&&o!=50&&o!=58&&!branch(g,o,p)){counts[o]++;lost=true;break;}
   if(!lost){++wins;cout<<"WIN ";show(p);}
  }
  cout<<"WINS "<<wins<<" WITNESSES ";for(int o=0;o<N;o++)if(counts[o])cout<<o<<":"<<counts[o]<<" ";cout<<endl;if(wins)return 1;
 }
 return 0;
}
