#define main oldmain
#include "quartic_six_cover.cpp"
#undef main
#include <cstring>
#include <climits>
using u32=uint32_t;
constexpr int K=1953125, M=K-1, N=M/4;
constexpr int P6=(15625-1)/4;
static uint8_t add3[125][125], mul3[5][125];
static uint16_t canon6[15625];
inline int add9(int a,int b){return add3[a%125][b%125]+125*add3[a/125%125][b/125%125]+15625*add3[a/15625][b/15625];}
inline int add6(int a,int b){return add3[a%125][b%125]+125*add3[a/125][b/125];}
inline int sc9(int a,int c){return mul3[c][a%125]+125*mul3[c][a/125%125]+15625*mul3[c][a/15625];}
inline int sc6(int a,int c){return mul3[c][a%125]+125*mul3[c][a/125];}
inline int sub9(int a,int b){return add9(a,sc9(b,4));}
Vec dg(int a,int d){Vec r(d);for(int&v:r)v=a%5,a/=5;return r;}
int enc(const Vec&a){int v=0;for(auto i=a.rbegin();i!=a.rend();i++)v=v*5+*i;return v;}
vector<Vec> proj(int n){vector<Vec> out;for(int i=0;i<n;i++){int m=1;for(int j=i+1;j<n;j++)m*=5;for(int c=0;c<m;c++){Vec v(n);v[i]=1;int h=c;for(int j=i+1;j<n;j++)v[j]=h%5,h/=5;out.push_back(v);}}return out;}
struct BigField{Vec f;vector<int> ex,lg;int trbasis[9],trtab[3][125];
 int mulslow(int a,int b,const Vec& p){auto x=dg(a,9),y=dg(b,9);int w[17]={};for(int i=0;i<9;i++)for(int j=0;j<9;j++)w[i+j]=(w[i+j]+x[i]*y[j])%5;for(int i=16;i>=9;i--)if(w[i])for(int j=0;j<9;j++)w[i-9+j]=mod(w[i-9+j]-w[i]*p[j]);int r=0;for(int i=8;i>=0;i--)r=r*5+w[i];return r;}
 int powslow(int a,int e,const Vec&p){int r=1;while(e){if(e&1)r=mulslow(r,a,p);a=mulslow(a,a,p);e>>=1;}return r;}
 int mulx(int a){auto x=dg(a,9);int w=x[8];for(int i=8;i>=1;i--)x[i]=mod(x[i-1]-w*f[i]);x[0]=mod(-w*f[0]);return enc(x);}
 BigField(){
 for(int a=0;a<125;a++){Vec x=dg(a,3);for(int b=0;b<125;b++){Vec y=dg(b,3),z(3);for(int i=0;i<3;i++)z[i]=(x[i]+y[i])%5;add3[a][b]=enc(z);}for(int c=0;c<5;c++){Vec z=x;for(int&v:z)v=v*c%5;mul3[c][a]=enc(z);}}
 for(int a=1;a<15625;a++){int h=a;while(h%5==0)h/=5;canon6[a]=sc6(a,inv[h%5]);}
 Vec pf;int v=M;for(int p=2;p*p<=v;p++)if(v%p==0){pf.push_back(p);while(v%p==0)v/=p;}if(v>1)pf.push_back(v);
 // Deterministic search: complete multiplicative order certifies field and primitivity.
 for(int h=1;h<K;h++){if(h%5==0)continue;Vec p=dg(h,9);if(powslow(5,M,p)!=1)continue;bool good=true;for(int l:pf)if(powslow(5,M/l,p)==1){good=false;break;}if(good){f=p;break;}}
 assert(f.size()==9);cout<<"primitive polynomial coefficient code="<<enc(f)<<" group factors";for(int p:pf)cout<<" "<<p;cout<<endl;
 ex.resize(2*M);lg.assign(K,-1);int x=1;for(int e=0;e<M;e++){assert(lg[x]==-1&&x);ex[e]=x;lg[x]=e;x=mulx(x);}assert(x==1);copy(ex.begin(),ex.begin()+M,ex.begin()+M);
 for(int j=0,z=1;j<9;j++,z*=5){int s=0;for(int i=0,x=z;i<9;i++,x=pow(x,5))s=add9(s,x);assert(s<5);trbasis[j]=s;}
 for(int k=0;k<3;k++)for(int a=0;a<125;a++){auto x=dg(a,3);int s=0;for(int i=0;i<3;i++)s+=x[i]*trbasis[3*k+i];trtab[k][a]=s%5;}
 }
 inline int mul(int a,int b)const{return a&&b?ex[lg[a]+lg[b]]:0;}
 inline int pow(int a,int e)const{return e==0?1:a?ex[(int)((int64_t)lg[a]*e%M)]:0;}
 inline int inverse(int a)const{assert(a);return ex[M-lg[a]];}
 inline int trace(int a)const{return (trtab[0][a%125]+trtab[1][a/125%125]+trtab[2][a/15625])%5;}
 int eval(const Vec&v,const vector<int>&mon)const{int s=0;for(int i=0;i<(int)v.size();i++)if(v[i])s=add9(s,sc9(mon[i],v[i]));return s;}
 vector<int> mon3(int x,int y)const{auto es=exps(3);vector<int> v;for(auto e:es)v.push_back(mul(pow(x,e[0]),pow(y,e[1])));return v;}
 vector<int> dual(const vector<int>&C)const{Mat r;for(int c:C){Vec u(9);for(int j=0,x=c;j<9;j++,x=mul(x,5))u[j]=trace(x);r.push_back(u);}auto b=nullspace(r,9);assert(b.size()==4);vector<int> out;for(auto&v:b)out.push_back(enc(v));return out;}
};
// Compute cubic numerators for H+T relative to a conic q1 through T.
Mat numerator_space(const Place&t,const Vec&f){auto Q=nullspace(t.c2,6);assert(Q.size()==3);int j=-1;for(int i=0;i<3;i++){for(auto&row:t.j2)if(dot(row,Q[i])){j=i;break;}if(j!=-1)break;}assert(j>=0);Vec q2=Q[j],q1=Q[(j+1)%3];Mat cols;for(int i=0;i<10;i++){Vec v(10);v[i]=1;cols.push_back(mulpol(v,3,q2,2));}for(int i=0;i<10;i++){Vec v(10);v[i]=1;Vec w=mulpol(v,3,q1,2);for(int&x:w)x=mod(-x);cols.push_back(w);}for(int i=0;i<3;i++){Vec v(3);v[i]=1;cols.push_back(mulpol(f,4,v,1));}Mat rows(21,Vec(23));for(int i=0;i<23;i++)for(int k=0;k<21;k++)rows[k][i]=cols[i][k];auto kernel=nullspace(rows,23);assert(kernel.size()==5);Mat num;for(auto&v:kernel)num.emplace_back(v.begin(),v.begin()+10);assert(rref(num,10)==5);return num;}
struct Quotient{int tab[3][125];vector<int>dlines;
 Quotient(const BigField& F,int x,int y){Mat D{dg(1,9),dg(x,9),dg(y,9)};Vec piv;assert(rref(D,9,&piv)==3);Vec free;for(int i=0;i<9;i++)if(find(piv.begin(),piv.end(),i)==piv.end())free.push_back(i);assert(free.size()==6);for(int k=0;k<3;k++)for(int a=0;a<125;a++){Vec u(9);auto v=dg(a,3);for(int j=0;j<3;j++)u[3*k+j]=v[j];for(int i=0;i<3;i++){int c=u[piv[i]];for(int j=0;j<9;j++)u[j]=mod(u[j]-c*D[i][j]);}Vec z;for(int j:free)z.push_back(u[j]);tab[k][a]=enc(z);}auto ds=proj(3);for(auto&d:ds)dlines.push_back(add9(d[0],add9(sc9(x,d[1]),sc9(y,d[2]))));assert(dlines.size()==31);}
 inline int get(int x)const{return add6(add6(tab[0][x%125],tab[1][x/125%125]),tab[2][x/15625]);}
};
struct Mark{vector<Vec> bcoef=proj(4);vector<pair<int,int>> pairs;uint8_t marked[15625];
 Mark(){for(int b=0;b<156;b++)for(int d=0;d<31;d++)pairs.emplace_back(b,d);mt19937 gen(20261207);shuffle(pairs.begin(),pairs.end(),gen);}
 inline bool one(int x,int&cnt){int p=canon6[x];assert(p!=0);if(!marked[p]){marked[p]=1;cnt++;}return cnt==P6;}
 // Returns number of uncovered projective quotient points. No restriction on extension.
 int run(const BigField&F,const Quotient&Q,const vector<int>&B,uint64_t &visits,int print){int ratios[156][3];int bindex[156][3];for(int bi=0;bi<156;bi++){auto&v=bcoef[bi];int b=0,j0=0;while(!v[j0])j0++;for(int j=0;j<4;j++)b=add9(b,sc9(B[j],v[j]));assert(b);int k=0;for(int j=0;j<4;j++)if(j!=j0){ratios[bi][k]=F.lg[B[j]]+M-F.lg[b];if(ratios[bi][k]>=M)ratios[bi][k]-=M;bindex[bi][k]=j;k++;}}
 int dl[31];for(int d=0;d<31;d++)dl[d]=F.lg[Q.dlines[d]];
 memset(marked,0,sizeof(marked));int cnt=0;for(auto [bi,di]:pairs){visits++;int v[3];for(int j=0;j<3;j++)v[j]=Q.get(F.ex[ratios[bi][j]+dl[di]]);assert(v[0]&&v[1]&&v[2]);int s1[5],s2[5];for(int c=0;c<5;c++)s1[c]=sc6(v[1],c),s2[c]=sc6(v[2],c);one(v[2],cnt);for(int k=0;k<5;k++)one(add6(v[1],s2[k]),cnt);for(int j=0;j<5;j++){int a=add6(v[0],s1[j]);for(int k=0;k<5;k++)one(add6(a,s2[k]),cnt);}if(cnt==P6)return 0;}
 if(print){cout<<"Uncovered ";for(int a=1;a<15625;a++)if(canon6[a]==a&&!marked[a])cout<<a<<",";cout<<endl;}return P6-cnt;
 }
};
// Diagonal curve x^4+y^4+c z^4. All points over odd extension have nonzero coordinates.
// Logs modulo N quotient diagonal F5* scalings; canonicalize Frobenius and equal-coefficient permutations.
vector<pair<int,int>> diagonal_points(const BigField&F,int c){vector<pair<int,int>> pts;long long raw=0;int negc=mod(-c);for(int e=0;e<N;e++){int rhs=sub9(negc,F.ex[4*e]);if(!rhs||F.lg[rhs]%4)continue;int h=F.lg[rhs]/4;raw++;if((int64_t)e*125%N==e&&(int64_t)h*125%N==h)continue;pair<int,int> p{e,h};bool keep=true;int E=e,H=h;for(int t=0;t<9&&keep;t++){int a[3]={E,H,0};if(c==1){for(int i=0;i<3&&keep;i++)for(int j=0;j<3&&keep;j++)if(j!=i){int k=3-i-j;pair<int,int> w{(a[i]-a[k]+N)%N,(a[j]-a[k]+N)%N};if(w<p)keep=false;}}else{if(pair<int,int>{E,H}<p||pair<int,int>{H,E}<p)keep=false;}E=E*5%N;H=H*5%N;}if(keep)pts.push_back(p);}cout<<"diagonal c="<<c<<" raw normalized points="<<raw<<" degree9 orbit representatives="<<pts.size()<<endl;return pts;}
int diagmain(int argc,char**argv){int c=argc>1?atoi(argv[1]):1,lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):INT_MAX;assert(c==1||c==2);BigField F;auto pts=diagonal_points(F,c);Field k3(3,{1,0,1});Vec f(15);f[0]=f[10]=1;f[14]=c;auto T=getplaces(k3,f);cout<<"T="<<T.size()<<endl;vector<Mat> Cnum;for(auto&t:T)Cnum.push_back(numerator_space(t,f));Mark marker;uint64_t total=0,eligible=0,excluded=0,holes=0,visits=0;for(int i=lo;i<(int)pts.size()&&i<hi;i++){auto [e,h]=pts[i];int x=F.ex[e],y=F.ex[h];auto mons=F.mon3(x,y);Quotient Q(F,x,y);int ec=0,hh=0;for(int t=0;t<(int)T.size();t++){total++;vector<int>C;for(auto&u:Cnum[t])C.push_back(F.eval(u,mons));Mat rows;for(int u:C){rows.push_back(dg(u,9));rows.push_back(dg(F.mul(u,x),9));}if(matrank(rows,9)!=9)continue;eligible++;ec++;auto B=F.dual(C);int z=marker.run(F,Q,B,visits,1);if(z){cout<<"HOLES c="<<c<<" P="<<i<<" t="<<t<<" "<<z<<" e="<<e<<" h="<<h<<endl;holes+=z;hh+=z;}else excluded++;}if(i%100==99||i==lo||i+1==hi||i+1==(int)pts.size())cout<<"PROGRESS c="<<c<<" i="<<i<<" e="<<ec<<" h="<<hh<<" total="<<total<<" eligible="<<eligible<<" excluded="<<excluded<<" holes="<<holes<<" visits="<<visits<<endl;}cout<<"TOTAL c="<<c<<" range="<<lo<<":"<<min(hi,(int)pts.size())<<" total="<<total<<" eligible="<<eligible<<" excluded="<<excluded<<" holes="<<holes<<" visits="<<visits<<endl;}
// General degree-nine point enumeration and full PGL(3,5) symmetry.
struct Poly{int a[5]={};int d=-1;void trim(){d=4;while(d>=0&&!a[d])d--;}};
Poly rem(const BigField&F,Poly a,const Poly&b){assert(b.d>=0);int il=F.lg[b.a[b.d]];for(int i=a.d;i>=b.d;i--)if(a.a[i]){int k=F.lg[a.a[i]]+M-il;for(int j=0;j<b.d;j++)if(b.a[j])a.a[i-b.d+j]=sub9(a.a[i-b.d+j],F.ex[(k+F.lg[b.a[j]])%M]);a.a[i]=0;}a.trim();return a;}
Poly monic(const BigField&F,Poly a){if(a.d<0)return a;int u=F.inverse(a.a[a.d]);for(int i=0;i<=a.d;i++)a.a[i]=F.mul(a.a[i],u);return a;}
Poly gcdpoly(const BigField&F,Poly a,Poly b){while(b.d>=0){Poly c=rem(F,a,b);a=b;b=c;}return monic(F,a);}
Poly shiftmod(const BigField&F,Poly a,const Poly&f){assert(f.d>0&&f.a[f.d]==1);int lead=a.a[f.d-1];for(int i=f.d-1;i>=1;i--)a.a[i]=a.a[i-1];a.a[0]=0;if(lead)for(int j=0;j<f.d;j++)if(f.a[j])a.a[j]=sub9(a.a[j],F.mul(lead,f.a[j]));a.trim();return a;}
vector<int> roots(const BigField&F,Poly f){f.trim();assert(f.d>=0);if(f.d==0)return {};f=monic(F,f);if(f.d==1)return {sc9(f.a[0],4)};
 Poly W[4];W[0].a[0]=1;W[0].d=0;for(int i=1;i<f.d;i++){W[i]=W[i-1];for(int j=0;j<5;j++)W[i]=shiftmod(F,W[i],f);}
 Poly Y[10];Y[0].a[1]=1;Y[0].d=1;for(int k=1;k<=9;k++){auto&out=Y[k];for(int i=0;i<f.d;i++)if(Y[k-1].a[i]){int z=F.pow(Y[k-1].a[i],5);for(int j=0;j<f.d;j++)if(W[i].a[j])out.a[j]=add9(out.a[j],F.mul(z,W[i].a[j]));}out.trim();}
 Poly h=Y[9];h.a[1]=sub9(h.a[1],1);h.trim();Poly g=gcdpoly(F,f,h);if(g.d==0)return {};if(g.d==1)return {sc9(g.a[0],4)};vector<Poly> parts{g};
 for(int l=0,c=1;l<9;l++,c*=5){bool all=true;for(auto&p:parts)if(p.d>1){all=false;break;}if(all)break;Poly tr;for(int k=0,z=c;k<9;k++,z=F.pow(z,5))for(int j=0;j<f.d;j++)if(Y[k].a[j])tr.a[j]=add9(tr.a[j],F.mul(z,Y[k].a[j]));tr.trim();vector<Poly> next;for(auto&p:parts){if(p.d==1){next.push_back(p);continue;}int sum=0;for(int a=0;a<5;a++){Poly t=tr;t.a[0]=sub9(t.a[0],a);t.trim();Poly v=gcdpoly(F,p,t);if(v.d>0){next.push_back(v);sum+=v.d;}}assert(sum==p.d);}parts=move(next);}
 vector<int> out;for(auto&p:parts){assert(p.d==1);out.push_back(sc9(p.a[0],4));}sort(out.begin(),out.end());assert(adjacent_find(out.begin(),out.end())==out.end());for(int y:out){int a=0;for(int i=f.d;i>=0;i--)a=add9(F.mul(a,y),f.a[i]);assert(a==0);}return out;}
int ev5(const Vec&f,const Vec&p){int s=0;auto es=exps(4);for(int i=0;i<15;i++)if(f[i]){int v=f[i];for(int j=0;j<3;j++)for(int k=0;k<es[i][j];k++)v=v*p[j]%5;s+=v;}return s%5;}
struct Auto{int row[3];};
vector<Auto> automorphisms(const Vec&f){auto pp=proj(3);Vec value(125);for(int k=0;k<125;k++)value[k]=ev5(f,dg(k,3));for(int a=1;a<125;a++)assert(value[a]);vector<Auto> out;int num=0;for(auto&a:pp)for(int bi=1;bi<125;bi++){Vec b=dg(bi,3);Vec cross{mod(a[1]*b[2]-a[2]*b[1]),mod(a[2]*b[0]-a[0]*b[2]),mod(a[0]*b[1]-a[1]*b[0])};if(cross==Vec(3))continue;for(int ci=1;ci<125;ci++){Vec c=dg(ci,3);if(dot(c,cross)==0)continue;num++;int lam=value[enc(a)]*inv[value[1]]%5;bool yes=true;for(auto&v:pp){int w=0;for(int j=2;j>=0;j--)w=5*w+(a[j]*v[0]+b[j]*v[1]+c[j]*v[2])%5;if(value[w]!=lam*value[enc(v)]%5){yes=false;break;}}if(yes)out.push_back({{a[0]+5*b[0]+25*c[0],a[1]+5*b[1]+25*c[1],a[2]+5*b[2]+25*c[2]}});}}assert(num==372000&&!out.empty());return out;}
struct Xrep{int e,deg;};
vector<Xrep> xreps(){vector<Xrep> out;for(int e=0;e<M;e++){int a=e,deg=0;bool keep=true;do{deg++;a=a*5%M;if(a<e)keep=false;}while(a!=e);assert(deg==1||deg==3||deg==9);if(keep&&deg>1)out.push_back({e,deg});}return out;}
long long expected_places9(int s,int t){long long p[10]={},c[7]={1},qpow[10]={1};for(int i=1;i<=9;i++)qpow[i]=qpow[i-1]*5;p[1]=6;p[2]=26-2*s;p[3]=126-3*t;for(int k=1;k<=3;k++){long long x=0;for(int j=1;j<=k;j++)x+=c[k-j]*p[j];assert(x%k==0);c[k]=-x/k;}for(int k=0;k<=2;k++)c[6-k]=qpow[3-k]*c[k];for(int k=4;k<=9;k++){long long x=0;for(int j=1;j<=6&&j<k;j++)x+=c[j]*p[k-j];if(k<=6)x+=k*c[k];p[k]=-x;}long long n=qpow[9]+1-p[9]-(3*t);assert(n%9==0);return n/9;}
vector<pair<int,int>> points(const BigField&F,const Vec&f,const vector<Auto>&G,int s,int t){auto es=exps(4);auto xs=xreps();vector<pair<int,int>> out;long long raw=0;int xdeg3=0;for(auto [e,deg]:xs){int x=F.ex[e],xp[5]={1};for(int k=1;k<=4;k++)xp[k]=F.mul(xp[k-1],x);Poly fy;for(int k=0;k<15;k++)if(f[k])fy.a[es[k][1]]=add9(fy.a[es[k][1]],sc9(xp[es[k][0]],f[k]));auto ys=roots(F,fy);for(int y:ys){assert(y);int h=F.lg[y];if(deg==3){if((int64_t)h*125%M==h)continue;int z=(int64_t)h*125%M;if(z<h||(int64_t)z*125%M<h)continue;xdeg3++;}raw++;pair<int,int> p{e,h};bool keep=true;if(G.size()>1){int cache[125];fill(cache,cache+125,-1);auto loglin=[&](int a){int &z=cache[a];if(z<0){int v=add9(add9(sc9(x,a%5),sc9(y,a/5%5)),a/25);assert(v);z=F.lg[v];}return z;};for(auto&g:G){int z=loglin(g.row[2]);int E=(loglin(g.row[0])-z+M)%M,H=(loglin(g.row[1])-z+M)%M;for(int j=0;j<9;j++){if(pair<int,int>{E,H}<p){keep=false;break;}E=E*5%M;H=H*5%M;}if(!keep)break;}}
 if(keep)out.push_back(p);}}
 long long expected=expected_places9(s,t);cout<<"raw degree9 places="<<raw<<" expected="<<expected<<" degree3 x="<<xdeg3<<" PGL="<<G.size()<<" orbit representatives="<<out.size()<<endl;assert(raw==expected);return out;}
int main(int argc,char**argv){assert(argc>=2);int ci=atoi(argv[1])-1;assert(ci>=0&&ci<31);int shard=argc>2?atoi(argv[2]):0,nshards=argc>3?atoi(argv[3]):1;assert(0<=shard&&shard<nshards);int limit=argc>4?atoi(argv[4]):INT_MAX;BigField F;Field k2(2,{2,0}),k3(3,{1,0,1});Vec f(curves[ci].begin(),curves[ci].end());auto S=getplaces(k2,f),T=getplaces(k3,f);auto G=automorphisms(f);auto pts=points(F,f,G,S.size(),T.size());int lo=(int64_t)pts.size()*shard/nshards,hi=(int64_t)pts.size()*(shard+1)/nshards;if(limit<hi-lo)hi=lo+limit;cout<<"curve="<<ci+1<<" T="<<T.size()<<" range="<<lo<<":"<<hi<<endl;vector<Mat> Cnum;for(auto&t:T)Cnum.push_back(numerator_space(t,f));Mark marker;uint64_t total=0,eligible=0,excluded=0,holes=0,visits=0;for(int i=lo;i<hi;i++){auto [e,h]=pts[i];int x=F.ex[e],y=F.ex[h];auto mons=F.mon3(x,y);Quotient Q(F,x,y);int ec=0,hh=0;for(int t=0;t<(int)T.size();t++){total++;vector<int>C;for(auto&u:Cnum[t])C.push_back(F.eval(u,mons));Mat rows;for(int u:C){rows.push_back(dg(u,9));rows.push_back(dg(F.mul(u,x),9));}if(matrank(rows,9)!=9)continue;eligible++;ec++;auto B=F.dual(C);int z=marker.run(F,Q,B,visits,1);if(z){cout<<"HOLES curve="<<ci+1<<" P="<<i<<" t="<<t<<" "<<z<<" e="<<e<<" h="<<h<<endl;holes+=z;hh+=z;}else excluded++;}if(i%1000==999||i==lo||i+1==hi)cout<<"PROGRESS curve="<<ci+1<<" i="<<i<<" e="<<ec<<" h="<<hh<<" total="<<total<<" eligible="<<eligible<<" excluded="<<excluded<<" holes="<<holes<<" visits="<<visits<<endl;}cout<<"TOTAL curve="<<ci+1<<" range="<<lo<<":"<<hi<<" points="<<pts.size()<<" T="<<T.size()<<" total="<<total<<" eligible="<<eligible<<" excluded="<<excluded<<" holes="<<holes<<" visits="<<visits<<endl;}
