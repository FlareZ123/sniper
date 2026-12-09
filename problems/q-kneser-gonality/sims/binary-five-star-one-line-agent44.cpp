#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;using U=uint32_t;using A=array<int,15>;
struct Edge{int i,j;};Edge E[15];int ei[6][6],li[6][6],inner[64];
int parity(int x){return popcount((U)x)&1;}
int rank(const vector<int>&a){int b[32]={},n=0;for(U x:a)while(x){int k=31-countl_zero(x);if(b[k])x^=b[k];else{b[k]=x;n++;break;}}return n;}
int xr(const A&a,int mask){int s=0;for(U m=mask;m;m&=m-1)s^=a[countr_zero(m)];return s;}
void setup(){int n=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){E[n]={i,j};ei[i][j]=ei[j][i]=n++;}for(int i=0;i<6;i++){int n=0;for(int j=0;j<6;j++)if(i!=j)li[i][j]=n++;}for(int s=0;s<64;s++)for(int e=0;e<15;e++)if((s>>E[e].i&1)&&(s>>E[e].j&1))inner[s]|=1<<e;}
const int L=11; // 013
int ev[15],H[6],nV,Vset[20];
int basisE[20];
void setupW(){fill(H,H+6,-1);fill(ev,ev+15,-1);nV=0;for(int i=0;i<6;i++)if(L>>i&1){H[i]=nV;Vset[nV++]=1<<i;}int q=nV;basisE[nV]=inner[L];Vset[nV++]=L;for(int e=0;e<15;e++){if(inner[L]>>e&1)ev[e]=q;else{ev[e]=nV;basisE[nV]=1<<e;Vset[nV++]=(1<<E[e].i)|(1<<E[e].j);}}assert(nV==16);}
int edgevec(int w){int z=0;for(U q=w;q;q&=q-1)z^=basisE[countr_zero(q)];return z;}
int localW(int s){int a=0;for(int i=0;i<nV;i++)if((s&Vset[i])==Vset[i])a|=1<<i;return a;}
int F[20],dom0[20];struct Con{int m;U bad;};vector<Con> cons;map<int,U> cm;uint64_t nodes[20],leaves=0,mt=0,ms=0;void checkM();
void addCon(int w){int f=0;for(U q=w&15;q;q&=q-1)f^=F[countr_zero(q)];int m=w&~15;if(!m){assert(f);return;}cm[m]|=1u<<f;}
int X[15];
void prepCons(){cm.clear();for(int s=0;s<64;s++)if(popcount((U)s)==3){int a=localW(s);for(int w=a;w;w=(w-1)&a)addCon(w);}for(int s=0;s<64;s++)if(popcount((U)s)==4){int a=localW(s),em=inner[s];assert(popcount((U)a)==7);for(int m=em;m;m=(m-1)&em){int x=0;for(U q=m;q;q&=q-1)x^=X[countr_zero(q)];if(x)continue;
 bool zero=true;for(int i=0;i<6;i++)if(s>>i&1){int p=0;for(U q=m;q;q&=q-1){int e=countr_zero(q),j=E[e].i==i?E[e].j:E[e].j==i?E[e].i:-1;if(j<0)continue;int l=((L>>i&1)&&(L>>j&1))?6:j;p^=1<<l;}if(p)zero=false;}if(zero)continue;int ct=0;for(int w=a;w;w=(w-1)&a){int z=edgevec(w)&m,inc=0;for(U q=z;q;q&=q-1){auto [i,j]=E[countr_zero(q)];inc^=(1<<i)|(1<<j);}if(!inc){addCon(w);ct++;}}assert(ct==15);}}cons.clear();for(auto[m,b]:cm)cons.push_back({m,b});}
void dfs(int un,int d){nodes[d]++;if(!un){leaves++;checkM();return;}int dom[20],deg[20]={};copy(dom0,dom0+20,dom);for(auto c:cons){int r=c.m&un;if(!r){int f=0;for(U q=c.m;q;q&=q-1)f^=F[countr_zero(q)];if(c.bad>>f&1)return;}else if(has_single_bit((U)r)){int f=0;for(U q=c.m^r;q;q&=q-1)f^=F[countr_zero(q)];int i=countr_zero((U)r);U bad=0;for(U q=c.bad;q;q&=q-1)bad|=1u<<(countr_zero(q)^f);dom[i]&=~bad;if(!dom[i])return;deg[i]+=popcount(c.bad);}else for(U q=r;q;q&=q-1)deg[countr_zero(q)]++;}int i0=-1,sz=33,dd=-1;for(U q=un;q;q&=q-1){int i=countr_zero(q),s=popcount((U)dom[i]);if(s<sz||(s==sz&&deg[i]>dd)){i0=i;sz=s;dd=deg[i];}}for(U q=dom[i0];q;q&=q-1){F[i0]=countr_zero(q);dfs(un^(1<<i0),d+1);}F[i0]=0;}
struct Tri{int S,v[3],e[3],comp;};Tri T[20];
void setupT(){int n=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)for(int k=j+1;k<6;k++)T[n++]={(1<<i)|(1<<j)|(1<<k),{i,j,k},{ei[i][j],ei[i][k],ei[j][k]},0};for(auto&t:T)for(int j=0;j<20;j++)if((t.S^T[j].S)==63)t.comp=j;}
int Fval(int w){int f=0;for(U q=w;q;q&=q-1)f^=F[countr_zero(q)];return f;}
U span(int t){auto&a=T[t];U s=0;for(int i=0;i<8;i++){int v=0;for(int j=0;j<3;j++)if(i>>j&1)v^=X[a.e[j]];if(v)s|=1u<<v;}return s;}
U pairS(int t){auto&a=T[t];U s=0;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)s|=1u<<(X[a.e[i]]^X[a.e[j]]);return s;}
int pack(int z,int h){int w=h;for(int i=3;i<nV;i++){int e=countr_zero((U)basisE[i]);if(z>>e&1)w|=1<<i;}return w;}
struct Opt{int p[3];U m[3];vector<pair<int,int>> ch;};
Opt makeOpt(int t,int v){Opt o{};auto&a=T[t];auto&b=T[a.comp];int n=0;for(int p=1;p<32;p++)if(!parity(p&v)&&!parity(p&X[b.e[0]])&&!parity(p&X[b.e[1]])&&!parity(p&X[b.e[2]])){assert(n<3);o.p[n++]=p;}assert(n==3);for(int k=0;k<3;k++){int p=o.p[k],ext=0,hm=0,c=0;for(int e=0;e<15;e++)if(!(a.S>>E[e].i&1)&&(a.S>>E[e].j&1)&&parity(p&X[e]))ext|=1<<e;for(int j=0;j<3;j++)c|=parity(p&X[a.e[j]])<<j;for(int i=0;i<6;i++)if((a.S>>i&1)&&H[i]>=0)hm|=1<<H[i];for(int z=0;z<8;z++){int bits=ext;for(int j=0;j<3;j++)if(z>>j&1)bits|=1<<a.e[j];bool ok=true;for(int i=0;i<6;i++)if(L>>i&1){int r=-1;for(int j=0;j<6;j++)if(i!=j&&(L>>j&1)){int e=ei[i][j],val=(bits>>e&1)^(E[e].i==i?parity(p&X[e]):0);if(r<0)r=val;else if(r!=val)ok=false;}}if(!ok)continue;int row[3]={(z^c)&3,(z&1)|((z^c)&4),z&6};if(a.S==L){for(int&x:row)x&=3;int r=0;for(int x:row)if(x)r|=1<<x;if(popcount((U)r)<2)continue;}else if(!row[0]||!row[1]||!row[2]||row[0]==row[1]||row[0]==row[2]||row[1]==row[2]||!(row[0]^row[1]^row[2]))continue;for(int h=hm;;h=(h-1)&hm){o.m[k]|=1u<<Fval(pack(bits,h));if(!h)break;}}}for(int a=0;a<16;a++)if(o.m[0]>>a&1)for(int b=0;b<16;b++)if((o.m[1]>>b&1)&&(o.m[2]>>(a^b)&1))o.ch.emplace_back(a,b);return o;}
bool checkOpt(const Opt&o,int*M){for(int i=0;i<3;i++)if(!(o.m[i]>>M[o.p[i]]&1))return false;return true;}
void checkM(){vector<pair<Opt,Opt>> opts[20];int best=-1,n=1000000000;for(int t=0;t<20;t++)if(t<T[t].comp){int e=T[t].comp;U m=T[t].S==L?pairS(e):T[e].S==L?pairS(t):span(t)&span(e);int total=0;for(U q=m;q;q&=q-1){int v=countr_zero(q);auto a=makeOpt(t,v),b=makeOpt(e,v);if(a.ch.empty()||b.ch.empty())continue;total+=a.ch.size()*b.ch.size();opts[t].emplace_back(move(a),move(b));}if(!total)return;if(total<n){n=total;best=t;}}for(auto&[a,b]:opts[best]){int bas[5]={a.p[0],a.p[1],b.p[0],b.p[1],0},xs[32];for(int i=0;i<16;i++){int x=0;for(int j=0;j<4;j++)if(i>>j&1)x^=bas[j];xs[i]=x;}for(int p=1;p<32;p++)if(find(xs,xs+16,p)==xs+16){bas[4]=p;break;}assert(bas[4]);for(int i=0;i<16;i++)xs[i+16]=xs[i]^bas[4];for(auto [x,y]:a.ch)for(auto [z,w]:b.ch)for(int f=0;f<16;f++){mt++;int M[32],c[5]={x,y,z,w,f};for(int i=0;i<32;i++){int x=0;for(int j=0;j<5;j++)if(i>>j&1)x^=c[j];M[xs[i]]=x;}bool ok=true;for(int t=0;t<20;t++)if(t<T[t].comp&&t!=best){bool found=false;for(auto&[a,b]:opts[t])if(checkOpt(a,M)&&checkOpt(b,M)){found=true;break;}if(!found){ok=false;break;}}if(ok){ms++;cerr<<"SURVIVING F/M ";for(int i=0;i<nV;i++)cerr<<F[i]<<",";cerr<<" M ";for(int i=0;i<5;i++)cerr<<M[1<<i]<<",";cerr<<endl;}}}}
int main(int argc,char**argv){setup();setupW();setupT();for(int i=0;i<4;i++)F[i]=1<<i;for(int i=4;i<nV;i++){int h=0;for(int j=0;j<6;j++)if((Vset[i]>>j&1)&&H[j]>=0)h|=1<<H[j];for(int v=0;v<16;v++)if(!(v&h))dom0[i]|=1<<v;}int id=0;while(cin>>X[0]){for(int i=1;i<15;i++)cin>>X[i];id++;if(argc>1&&stoi(argv[1])!=id)continue;fill(nodes,nodes+20,0);leaves=mt=ms=0;prepCons();cerr<<"id "<<id<<" constraints "<<cons.size()<<endl;dfs(65520,0);cout<<"id "<<id<<" leaves "<<leaves<<" maps "<<mt<<" survivors "<<ms<<" nodes ";for(int i=0;i<=12;i++)cout<<nodes[i]<<",";cout<<endl;assert(!ms);if(argc==1)assert(leaves==(id==13?24:0)&&mt==(id==13?49152:0));}if(argc==1)assert(id==13);}
