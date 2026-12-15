// Exact convex mixtures of complete literal quotient configurations.
// Source-capacity changes are repaired on the forward DAG before max-flow.
#define main old_tuple_main
#include "tuple_transport_agent138.cpp"
#undef main
#include "layered_core_agent138.hpp"
#include <immintrin.h>
#include <omp.h>
struct It{M e,comp;int group;};
struct Config{vector<int> l;L demand;string name;};
using W=__uint128_t;
void zeta(vector<W>&a,bool inv){size_t N=a.size();for(size_t h=1;h<N;h*=2){
 #pragma omp parallel for schedule(static) if(N>=1048576)
 for(size_t i=0;i<N/2;i++){size_t b=i&(h-1),j=(i-b)*2+b;if(inv)a[j+h]-=a[j];else a[j+h]+=a[j];}}}
int main(int argc,char**argv){assert(argc>=4);r=atoi(argv[1]);int K=atoi(argv[2]);assert(2<=r&&r<=9&&1<=K&&K<=256);n=3*r+1;full=(1u<<n)-1;omp_set_num_threads(3);
 for(int i=0;i<=n;i++){C[i][0]=1;for(int j=1;j<=min(i,r);j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}
 int V=C[n][r];vector<int>id(V,-1),pid(V,-1),single(1u<<(n-2),-1);vector<M>s,I;vector<It>P;vector<array<int,3>>G;
 for(M m=(1u<<r)-1;m<=full;m=nxt(m)){if(__builtin_popcount(m&3)==1){id[idx(m)]=s.size();if(m&1)single[m>>2]=s.size();else assert(single[m>>2]+1==(int)s.size());s.push_back(m);}else if(!(m&3)&&allowed(m)){if(fibre(m))I.push_back(m);else{pid[idx(m)]=P.size();M comp=full&~(m|3u);comp^=1u<<(31-__builtin_clz(comp));P.push_back({m,comp,-1});}}}
 int ns=s.size(),ni=I.size(),gs=ns+ni;for(int i=0;i<ni;i++)id[idx(I[i])]=ns+i;map<array<int,3>,int>gid;
 for(auto&it:P){M e=it.e,f=early(e,false),g=early(e,true),l=pred(e);assert(f&&__builtin_popcount(f&3)==1&&valid(e,f));if(g&&(g&3)==3){int p=2;while(g>>p&1)p++;g=(g&~2u)|(1u<<p);}if(g&&__builtin_popcount(g&3)!=1)g=0;if(g)assert(valid(e,g));if(l)assert(fibre(l)&&allowed(l));array<int,3>key={id[idx(f)],g?id[idx(g)]:-1,l?id[idx(l)]:-1};assert(key[0]>=0&&(!g||key[1]>=0)&&(!l||key[2]>=ns));if(key[0]==key[1])key[1]=-1;if(key[1]>=0&&key[1]<key[0])swap(key[0],key[1]);auto [j,newg]=gid.emplace(key,G.size());if(newg)G.push_back(key);it.group=j->second;}
 int S=gs+G.size(),T=S+1,inf=(2*P.size()+1)*K;LayerFlow f(T+1,S,T);f.a.reserve(62000000);vector<int>src(S),sink(gs),capacity(gs),base(S);for(auto&it:P)base[gs+it.group]++;
 for(int i=0;i<ns;i++){src[i]=f.add(S,i,0);sink[i]=f.add(i,T,K);capacity[i]=1;M m=s[i];for(int p=0;p<n-1;p++)if((m>>p&3)==1){int j=id[idx(m^(3u<<p))];if(j>=0&&j<ns)f.add(i,j,inf);}}for(int i=0;i<ni;i++){int j=ns+i;src[j]=f.add(S,j,0);capacity[j]=fibre(I[i])-1;sink[j]=f.add(j,T,K*capacity[j]);M m=I[i];for(int p=0;p<n-1;p++)if((m>>p&3)==2){int k=id[idx(m^(3u<<p))];if(k>=ns)f.add(j,k,inf);}}for(int i=0;i<(int)G.size();i++){int j=gs+i;src[j]=f.add(S,j,0);for(int k:G[i])if(k>=0)f.add(j,k,inf);}
 vector<Config>conf;vector<vector<unsigned char>>cuts;vector<L>cutcap;vector<M>splits;M cm=(1u<<(2*r-2))-1;for(M x=(1u<<(r-1))-1;x<=cm;x=nxt(x))splits.push_back(x);
 auto loadfile=[&](string name){Config c{base,L(P.size()),name};if(name!="-"){ifstream in(name);assert(in);vector<char>seen(P.size());M e,a,b;while(in>>e>>a>>b){assert(__builtin_popcount(e)==r&&__builtin_popcount(a)==r&&__builtin_popcount(b)==r&&!(e&(a|b))&&!(a&b)&&(a&3)==1&&(b&3)==2);int p=pid[idx(e)];assert(p>=0&&!seen[p]);seen[p]=1;int x=id[idx(a)],y=id[idx(b)];assert(x>=0&&x<ns&&y>=0&&y<ns);assert(c.l[gs+P[p].group]>0);c.l[gs+P[p].group]--;c.l[x]++;c.l[y]++;c.demand++;}}assert(accumulate(c.l.begin(),c.l.end(),0LL)==c.demand);conf.push_back(move(c));};
 for(int i=3;i<argc;i++)loadfile(argv[i]);
 auto scores=[&](){cout<<"MATRIX "<<cuts.size()<<' '<<conf.size()<<'\n';for(int j=0;j<(int)cuts.size();j++){for(auto&c:conf){L z=-cutcap[j];for(int i=0;i<S;i++)if(cuts[j][i])z+=c.l[i];cout<<z<<' ';}cout<<'\n';}cout<<"END"<<endl;};
 int value=0;cerr<<"ENSEMBLE DOMAIN "<<ns<<' '<<ni<<' '<<P.size()<<' '<<G.size()<<" configs "<<conf.size()<<" scale "<<K<<"\n";cout<<"READY "<<conf.size()<<endl;
 string cmd;while(cin>>cmd){if(cmd=="quit")break;if(cmd=="add"){string path;cin>>path;loadfile(path);cout<<"ADDED "<<conf.size()<<endl;continue;}if(cmd=="scores"){scores();continue;}
 if(cmd=="mix"){
  vector<int>w(conf.size()),load(S),def(T+1);for(int&x:w){assert(cin>>x);assert(x>=0);}assert(accumulate(w.begin(),w.end(),0)==K);for(int j=0;j<(int)w.size();j++)if(w[j])for(int i=0;i<S;i++)load[i]+=w[j]*conf[j].l[i];L H=accumulate(load.begin(),load.end(),0LL);assert(H<inf);
  for(int i=0;i<S;i++){int a=src[i],old=f.a[a^1].c;if(old>load[i]){def[i]=old-load[i];f.a[a^1].c=load[i];}f.a[a].c=load[i]-f.a[a^1].c;}
  auto repair=[&](int i){int z=def[i];if(!z)return;for(int a=f.head[i];a>=0&&z;a=f.a[a].next)if(!(a&1)&&f.a[a^1].c){int q=min(z,f.a[a^1].c);f.a[a^1].c-=q;f.a[a].c+=q;z-=q;def[f.a[a].v]+=q;}assert(!z);};
  for(int i=gs;i<S;i++)repair(i);for(int i=0;i<ns;i++)repair(i);for(int i=gs-1;i>=ns;i--)repair(i);value-=def[T];assert(value>=0);int extra=f.run(ns,ni,gs);value+=extra;assert(!f.bfs());vector<L>bal(T+1);L cut=0,cap=0;for(int a=0;a<(int)f.a.size();a+=2){auto x=f.a[a],y=f.a[a^1];assert(x.c>=0&&y.c>=0);bal[y.v]-=y.c;bal[x.v]+=y.c;if(f.level[y.v]>=0&&f.level[x.v]<0)cut+=x.c+y.c;}for(int i=0;i<=T;i++)assert(bal[i]==(i==S?-value:i==T?value:0));assert(cut==value);for(int i=0;i<S;i++)assert(f.a[src[i]].c+f.a[src[i]^1].c==load[i]);for(int i=0;i<gs;i++)assert(f.a[sink[i]].c+f.a[sink[i]^1].c==K*capacity[i]);
  vector<unsigned char>c(S);for(int i=0;i<S;i++)c[i]=f.level[i]>=0;for(int i=0;i<gs;i++)if(c[i])cap+=capacity[i];L q=-cap*K;for(int i=0;i<S;i++)if(c[i])q+=load[i];assert(q==H-value);if(find(cuts.begin(),cuts.end(),c)==cuts.end()){cuts.push_back(move(c));cutcap.push_back(cap);}cout<<"MIX VERIFIED "<<H<<' '<<value<<' '<<H-value<<' '<<K<<' '<<cuts.size()<<" upper "<<setprecision(12)<<ns+C[n-2][r-2]+double(H-value)/K<<endl;
  continue;}
 if(cmd=="price"){
  assert(!cuts.empty());vector<int>q(cuts.size());for(int&x:q){assert(cin>>x);assert(x>=0);}int Wgt=accumulate(q.begin(),q.end(),0);assert(Wgt>=1&&Wgt<=8);string path;cin>>path;vector<int>p(S);for(int j=0;j<(int)cuts.size();j++)if(q[j])for(int i=0;i<S;i++)p[i]+=q[j]*cuts[j][i];
  // Coefficients in radix 2^b count exact ordered splits. No carries on
  // the queried degree 2k; truncate exponents >= Wgt in unsigned arithmetic.
  int ell=n-3,k=r-1,b=0;while((1u<<b)<=splits.size())b++;assert(b*Wgt<=128);size_t Z=size_t(1)<<ell;vector<W>a(Z),c(Z);M all=(1u<<ell)-1;for(M A=(1u<<k)-1;A<=all;A=nxt(A)){int j=single[A];assert(j>=0);if(p[j]<Wgt)a[A]=W(1)<<(b*p[j]);if(p[j+1]<Wgt)c[A]=W(1)<<(b*p[j+1]);}zeta(a,false);zeta(c,false);
  #pragma omp parallel for schedule(static) if(Z>=1048576)
  for(size_t i=0;i<Z;i++)a[i]*=c[i];c.clear();c.shrink_to_fit();zeta(a,true);W mask=(W(1)<<b)-1;Config col{base,L(P.size()),path};ofstream out(path);assert(out);L cost=0,matched=0,scans=0;mt19937 rng(138+conf.size());shuffle(splits.begin(),splits.end(),rng);
  for(auto&it:P){int g=gs+it.group,goal=p[g];W z=a[it.comp>>2];int best=goal;for(int j=0;j<goal;j++)if((z>>(b*j))&mask){best=j;break;}if(r<=5){int literal=goal;for(M split:splits){M A=_pdep_u32(split,it.comp),B=it.comp^A;literal=min(literal,p[single[A>>2]]+p[single[B>>2]+1]);}assert(best==literal);}if(best==goal){cost+=goal;continue;}int st=rng()%splits.size(),x=-1,y=-1;for(int j=0;j<(int)splits.size();j++){M A=_pdep_u32(splits[(st+j)%splits.size()],it.comp),B=it.comp^A;int u=single[A>>2],v=single[B>>2]+1;scans++;if(p[u]+p[v]==best){x=u;y=v;break;}}assert(x>=0&&y>=0);assert(!(it.e&(s[x]|s[y]))&&!(s[x]&s[y]));col.l[g]--;col.l[x]++;col.l[y]++;col.demand++;matched++;cost+=best;out<<it.e<<' '<<s[x]<<' '<<s[y]<<'\n';}
  L check=0;for(int i=0;i<S;i++){assert(col.l[i]>=0);check+=L(col.l[i])*p[i];}assert(check==cost);L cap=0;for(int j=0;j<(int)q.size();j++)cap+=q[j]*cutcap[j];conf.push_back(move(col));cout<<"PRICE VERIFIED cost "<<cost<<" cap "<<cap<<" margin "<<cost-cap<<" matched "<<matched<<" scans "<<scans<<" configs "<<conf.size()<<endl;continue;}
 assert(false);
 }
}
