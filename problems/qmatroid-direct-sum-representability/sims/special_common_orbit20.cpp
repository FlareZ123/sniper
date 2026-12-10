// Exact constant-special-pencil common-core census for q=5, m=9.
// Compile: g++ -O3 -march=native -fopenmp -std=c++17 special_common_census20.cpp -o special_common
// Usage: ./special_common START COUNT THREADS (Frobenius-orbit representatives).
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <omp.h>
using namespace std;
constexpr int Q=125,Q2=Q*Q,K=Q2*Q,M=(K-1)/4,PID=2*Q2;
int ad[Q][Q],mu[Q][Q],ne[Q],iv[Q],p5[Q],p25[Q],norm[Q],tr[Q],pn[Q],nw[Q2],logs[K],expv[M],orb[M];
constexpr int ORBS=16276;
vector<pair<uint8_t,uint8_t>> planes;
int addE(int a,int b){int r=0,d=1;for(int i=0;i<3;i++,d*=5){r+=((a%5+b%5)%5)*d;a/=5;b/=5;}return r;}
int mulE(int a,int b){int x[3],y[3],c[5]={};for(int i=0;i<3;i++){x[i]=a%5;a/=5;y[i]=b%5;b/=5;}for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]+=x[i]*y[j];for(int i=4;i>=3;i--){c[i-1]-=c[i];c[i-3]-=c[i];}int r=0,d=1;for(int i=0;i<3;i++,d*=5)r+=((c[i]%5+5)%5)*d;return r;}
int powE(int x,int n){int r=1;while(n){if(n&1)r=mu[r][x];x=mu[x][x];n>>=1;}return r;}
inline int addK(int a,int b){return ad[a%Q][b%Q]+Q*ad[a/Q%Q][b/Q%Q]+Q2*ad[a/Q2][b/Q2];}
inline int scK(int a,int x){return mu[a%Q][x]+Q*mu[a/Q%Q][x]+Q2*mu[a/Q2][x];}
int mulK(int a,int b){int x[3]={a%Q,a/Q%Q,a/Q2},y[3]={b%Q,b/Q%Q,b/Q2},c[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)c[i+j]=ad[c[i+j]][mu[x[i]][y[j]]]; // T^3=1+7T
 c[0]=ad[c[0]][c[3]];c[1]=ad[c[1]][ad[mu[c[3]][7]][c[4]]];c[2]=ad[c[2]][mu[c[4]][7]];return c[0]+Q*c[1]+Q2*c[2];}
int powK(int a,int n){int r=1;while(n){if(n&1)r=mulK(r,a);a=mulK(a,a);n>>=1;}return r;}
vector<int> P,D; int fb[Q];
void init(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){ad[a][b]=addE(a,b);mu[a][b]=mulE(a,b);}for(int a=0;a<Q;a++){ne[a]=mu[a][4];p5[a]=powE(a,5);p25[a]=powE(a,25);norm[a]=powE(a,31);tr[a]=ad[ad[a][p5[a]]][p25[a]];assert(tr[a]<5&&norm[a]<5);if(a){iv[a]=powE(a,123);assert(mu[a][iv[a]]==1);}pn[a]=a;for(int s=2;s<5;s++)pn[a]=min(pn[a],mu[a][s]);if(a&&pn[a]==a){P.push_back(a);if(!tr[a])D.push_back(a);}}
 assert(P.size()==31&&D.size()==6);for(int u=0;u<Q;u++)for(int v=0;v<Q;v++){int z=u+Q*v;for(int s=2;s<5;s++)z=min(z,mu[u][s]+Q*mu[v][s]);nw[u+Q*v]=z;}assert(count_if(nw+1,nw+Q2,[i=1](int a)mutable{return a==i++;})==3906);
 for(int x=0;x<Q;x++){assert(ad[mu[mu[x][x]][x]][ne[ad[1][mu[7][x]]]]!=0);fb[ad[x][ne[p5[x]]]]=p5[x];} // f(X) representative; differs only by F
 int g=Q;for(;g<K;g++){if(powK(g,M/19)<5||powK(g,M/31)<5||powK(g,M/829)<5)continue;break;}assert(g<K);fill(logs,logs+K,-1);int x=1;for(int i=0;i<M;i++){expv[i]=x;for(int s=1;s<5;s++){int a=scK(x,s);assert(a&&logs[a]==-1);logs[a]=i;}x=mulK(x,g);}assert(x>0&&x<5);for(int a=1;a<K;a++)assert(logs[a]>=0);cout<<"K modulus T^3=1+7T, generator="<<g<<endl;}
inline int diff(int a,int b){int d=a-b;return d<0?d+M:d;}

// PGL_2(F5) orbits on non-F projective ratios. Addition by every F scalar,
// inversion, and F* scaling generate all fractional linear transformations.
void orbit_tables(){int count=0;fill(orb,orb+M,0);for(int d=1;d<M;d++)if(!orb[d]){++count;vector<int> queue={d};orb[d]=count;for(size_t j=0;j<queue.size();j++){int a=queue[j];auto put=[&](int b){assert(b>0&&b<M);if(!orb[b]){orb[b]=count;queue.push_back(b);}else assert(orb[b]==count);};put(M-a);for(int k=1;k<5;k++)put(logs[addK(expv[a],k)]);}assert(queue.size()==30);}assert(count==ORBS);cout<<"ratio orbits="<<count<<endl;
 // A plane with nonzero outer projection has exactly one core point and
 // is determined by the outer vector modulo that core line.
 for(int i=1;i<31;i++)for(int y=0;y<Q;y++){bool rep=true;for(int f=1;f<5;f++)if(ad[y][mu[P[i]][f]]<y)rep=false;if(rep)planes.emplace_back(i,31+y);}
 for(int h:P){int a=-1,b=-1;for(int i=0;i<31;i++)if(!tr[mu[h][P[i]]]){if(a<0)a=i;else{b=i;break;}}assert(a>=0&&b>=0);planes.emplace_back(a,b);}
 for(int y=0;y<Q;y++){bool rep=true;for(int f=1;f<5;f++)if(ad[y][f]<y)rep=false;if(rep)planes.emplace_back(0,31+y);}
 assert(planes.size()==806);
}

inline int det2(int a,int b,int c,int d){return (a*d-b*c+25)%5;}
inline int det3(const array<int,9>& a){return ((a[0]*(a[4]*a[8]-a[5]*a[7])-a[1]*(a[3]*a[8]-a[5]*a[6])+a[2]*(a[3]*a[7]-a[4]*a[6]))%5+5)%5;}
struct Pt{int u,v;};
Pt S(int x){return {p5[x],ad[x][ne[p5[x]]]};}
Pt T(int y,int a,int c){int w=ad[y][ne[p5[y]]];return {ad[y][ne[mu[a][w]]],mu[c][w]};}
int dir(Pt s){return s.v?mu[s.u][iv[s.v]]:Q;}
int id(Pt s){return nw[s.u+Q*s.v];}
int fquot(int x){return x-x%5;}
using Points=array<uint16_t,156>;
struct Candidate{uint16_t a,c,Rp,sb;Points pts;};
struct Group{Points A;vector<Candidate> B;vector<int> off;vector<uint16_t> incidence;};
array<Group,125> groups;
Points pts(int a,int c,int R,int s,bool first){Points p{};int j=0;for(int x:P)p[j++]=id(first?S(x):T(x,a,c));for(int x=0;x<Q;x++){Pt z=first?S(x):T(x,a,c);p[j++]=Q2+ad[z.u][s]+Q*ad[z.v][R];}assert(j==156&&p[0]==1);auto t=p;sort(t.begin(),t.end());assert(adjacent_find(t.begin(),t.end())==t.end());return p;}
// Linear phase gate via normal to the 5-space S+T in F^6.
array<int,6> normalST(int a,int c){int m[5][6];int row=0;auto add=[&](Pt p){int x=p.u,y=p.v;for(int j=0;j<3;j++){m[row][j]=x%5;x/=5;m[row][j+3]=y%5;y/=5;}row++;};for(int x:{1,5,25})add(S(x));for(int x:{5,25})add(T(x,a,c));int r=0,piv[5],in5[5]={0,1,3,2,4};for(int j=0;j<6&&r<5;j++){int k=r;while(k<5&&!m[k][j])k++;if(k==5)continue;for(int i=0;i<6;i++)swap(m[k][i],m[r][i]);int z=in5[m[r][j]];for(int i=0;i<6;i++)m[r][i]=m[r][i]*z%5;for(int k=0;k<5;k++)if(k!=r){int d=m[k][j];for(int i=0;i<6;i++)m[k][i]=(m[k][i]-d*m[r][i]+25)%5;}piv[r++]=j;}assert(r==5);array<int,6> n{};int f=0;for(int i=0;i<5;i++){if(piv[i]==f)f++;else break;}n[f]=1;for(int i=0;i<5;i++)n[piv[i]]=(5-m[i][f])%5;return n;}
int evaln(const array<int,6>& n,int u,int v){int x=0;for(int j=0;j<3;j++){x+=n[j]*(u%5)+n[j+3]*(v%5);u/=5;v/=5;}return x%5;}
void templates(){int x0=D[0],x1=D[1];assert(pn[x0]!=pn[x1]);int xs[2]={x0,x1};int direction[Q+1]={};Pt sdir[Q+1];for(int x:P){Pt s=S(x);int k=dir(s);assert(!direction[k]);direction[k]=1;sdir[k]=s;}
 for(int R=0;R<5;R++)for(int s=0;s<Q;s+=5)groups[R*25+s/5].A=pts(0,0,R,s,true);
 long long corecnt[2][3]={},paircnt[2]={};
 for(int c=1;c<Q;c++){vector<int> roots;for(int e:D)if(!tr[iv[mu[e][c]]])roots.push_back(e);assert(roots.size()<=2);if(c<5)assert(roots.empty());
  for(int a=0;a<Q;a++){
   bool seen[Q]={},good=true;for(int y:P){Pt t=T(y,a,c);int k=dir(t);if(!direction[k])continue;Pt s=sdir[k];int lam=pn[t.v?mu[s.v][iv[t.v]]:mu[s.u][iv[t.u]]];if(seen[lam]){good=false;break;}seen[lam]=true;}
   int b=ad[1][ne[a]],cc=ad[a][ne[c]],d=ad[ad[1][c]][ne[a]];int rank=(b==0&&cc==0)?6:(b&&cc&&norm[cc]==norm[ne[b]]?8:9);bool expected=rank==6?norm[a]!=norm[d]:rank==9?true:(norm[mu[a][iv[b]]]+norm[mu[d][iv[cc]]]+tr[mu[mu[a][iv[b]]][mu[d][iv[cc]]]])%5!=1;assert(good==expected);if(!good||(!a&&!d))continue;assert(rank>=8);corecnt[rank-8][roots.size()]++;
   if(roots.empty())continue;auto n=normalST(a,c);int na=ad[1][ne[a]];
   for(int idx=0;idx<(int)roots.size();idx++){int eL=roots[idx],eR=roots[roots.size()-1-idx];int L=tr[mu[eL][fb[iv[mu[eL][c]]]]],Rval=tr[mu[eR][fb[iv[mu[eR][c]]]]];int Rp=mu[c][(10-2*L)%5],R=(20-2*(Rval+tr[mu[na][iv[c]]]))%5;
    int sum=-1;for(int s=0;s<Q;s+=5){bool ok=true;int Z=ad[s][mu[R][Rp]];for(int e:D){array<int,9> m{};for(int i=0;i<2;i++)for(int j=0;j<2;j++)m[i*3+j]=tr[mu[e][mu[xs[i]][mu[c][xs[j]]]]];for(int i=0;i<2;i++){m[i*3+2]=tr[mu[e][ad[fb[xs[i]]][mu[Rp][xs[i]]]]];m[6+i]=tr[mu[e][ad[ad[fb[xs[i]]][mu[na][xs[i]]]][mu[R][mu[c][xs[i]]]]]];}m[8]=tr[mu[e][Z]];if(det3(m)){ok=false;break;}}if(ok){assert(sum<0);sum=s;}}
    assert(sum>=0);int num=0;for(int sa=0;sa<Q;sa+=5){int sb=ad[sum][ne[sa]];assert(sb%5==0);if(!evaln(n,ad[sb][ne[sa]],ad[Rp][ne[R]]))continue;num++;auto &g=groups[R*25+sa/5];g.B.push_back({(uint16_t)a,(uint16_t)c,(uint16_t)Rp,(uint16_t)sb,pts(a,c,Rp,sb,false)});paircnt[rank-8]++;}assert(num==20);
   }
  }
 }
 assert(corecnt[0][0]==820&&corecnt[0][1]==480&&corecnt[0][2]==1200&&corecnt[1][0]==3704&&corecnt[1][1]==2280&&corecnt[1][2]==5700);assert(paircnt[0]==57600&&paircnt[1]==273600);cout<<"templates rank8="<<paircnt[0]<<" rank9="<<paircnt[1]<<endl;
 for(auto &g:groups){assert(g.B.size()<65536);g.off.assign(PID+1,0);for(auto& b:g.B)for(int j=1;j<156;j++)g.off[b.pts[j]+1]++;partial_sum(g.off.begin(),g.off.end(),g.off.begin());g.incidence.resize(g.off.back());auto next=g.off;for(int i=0;i<(int)g.B.size();i++)for(int j=1;j<156;j++)g.incidence[next[g.B[i].pts[j]]++]=i;assert(g.incidence.size()==155*g.B.size());}
}
vector<int> orbits(){vector<unsigned char> seen(K);vector<int> a;for(int x=Q;x<K;x++)if(!seen[x]){a.push_back(x);int y=x;for(int j=0;j<9;j++){assert(y>=Q&&!seen[y]);seen[y]=1;y=powK(y,5);}assert(y==x);}assert(a.size()==217000);return a;}
struct Stats{long long theta=0,templates=0,ratioVisits=0,gateSurv=0,full=0,wins=0;};
struct Work{vector<int> logById,head,next,marks;vector<unsigned char> dead;int epoch=0;Stats st;Work():logById(PID,-1),head(ORBS+1,-1),next(PID,-1),marks(ORBS+1,0){} };
void search(int z,Work& w){int zq=powK(z,125),zqq=powK(zq,125),t2=addK(addK(z,zq),zqq),t1=scK(addK(addK(mulK(z,zq),mulK(z,zqq)),mulK(zq,zqq)),4);assert(t1<Q&&t2<Q);int eta=addK(addK(mulK(z,z),scK(z,ne[t2])),ne[mu[t1][3]]);assert(eta>=Q);int zv[Q];for(int v=0;v<Q;v++)zv[v]=scK(z,v);
 fill(w.head.begin(),w.head.end(),-1);int nt=0;auto record=[&](int id,int value){int l=logs[value];assert(value&&l>=0);w.logById[id]=l;nt++;if(id==1){assert(l==0);return;}int o=orb[l];assert(o>0);w.next[id]=w.head[o];w.head[o]=id;};
 for(int v=0;v<Q;v++)for(int u=0;u<Q;u++){int id0=u+Q*v,x=addK(u,zv[v]);if(id0&&nw[id0]==id0)record(id0,x);record(Q2+id0,addK(x,eta));}assert(nt==19531);
 for(auto& g:groups){if(g.B.empty())continue;int n=g.B.size(),live=n;w.st.templates+=n;w.dead.assign(n,0);w.epoch++;int al[156];for(int i=0;i<156;i++)al[i]=w.logById[g.A[i]];assert(al[0]==0);auto drop=[&](int o){if(w.marks[o]==w.epoch)return;w.marks[o]=w.epoch;for(int id=w.head[o];id>=0;id=w.next[id])for(int j=g.off[id];j<g.off[id+1];j++){int i=g.incidence[j];if(!w.dead[i]){w.dead[i]=1;--live;}}};
  for(auto [i,j]:planes){int d=diff(al[i],al[j]);assert(d);drop(orb[d]);w.st.ratioVisits++;if(!live)break;}
  w.st.gateSurv+=live;if(!live)continue;
  for(int i=0;i<n;i++)if(!w.dead[i]){w.st.full++;const auto& b=g.B[i];bool ok=true;for(auto [j,k]:planes){int d=diff(w.logById[b.pts[j]],w.logById[b.pts[k]]);if(!d||w.marks[orb[d]]==w.epoch){ok=false;break;}}if(ok){vector<int> products;for(int a:al)for(int j=0;j<156;j++){int d=a+w.logById[b.pts[j]];if(d>=M)d-=M;products.push_back(d);}sort(products.begin(),products.end());assert(adjacent_find(products.begin(),products.end())==products.end());w.st.wins++;int gi=&g-&groups[0];
#pragma omp critical
 {cout<<"WITNESS z="<<z<<" eta="<<eta<<" A(R,s)="<<gi/25<<","<<5*(gi%25)<<" B(a,c,Rp,sb)="<<b.a<<","<<b.c<<","<<b.Rp<<","<<b.sb<<endl;}}}
 }
 w.st.theta++;
}
int main(int argc,char**argv){int start=argc>1?stoi(argv[1]):0,count=argc>2?stoi(argv[2]):100,threads=argc>3?stoi(argv[3]):4;assert(start>=0&&count>=0&&start+count<=217000&&threads>=1);init();orbit_tables();templates();auto zz=orbits();omp_set_num_threads(threads);vector<Work> workers(threads);auto begin=chrono::steady_clock::now();int done=0;
#pragma omp parallel for schedule(dynamic,8)
 for(int i=start;i<start+count;i++){auto& w=workers[omp_get_thread_num()];search(zz[i],w);int n;
#pragma omp atomic capture
 n=++done;
 if(n%1000==0){
#pragma omp critical
 {cout<<"progress "<<n<<"/"<<count<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;}}
 }
 Stats s;for(auto& w:workers){s.theta+=w.st.theta;s.templates+=w.st.templates;s.ratioVisits+=w.st.ratioVisits;s.gateSurv+=w.st.gateSurv;s.full+=w.st.full;s.wins+=w.st.wins;}assert(s.theta==count&&s.templates==331200LL*count&&s.gateSurv==s.full);cout<<"TOTAL start="<<start<<" theta="<<s.theta<<" templates="<<s.templates<<" ratioVisits="<<s.ratioVisits<<" gateSurvivors="<<s.gateSurv<<" full="<<s.full<<" wins="<<s.wins<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;}
