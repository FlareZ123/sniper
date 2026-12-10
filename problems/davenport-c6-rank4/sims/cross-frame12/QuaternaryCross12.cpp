#include "CrossFrame12.hpp"
#include <chrono>
#include <numeric>
#include <unordered_set>
using W=array<int,4>;using Eq4=array<uint8_t,40>;
struct G4s{
 int n,r=0;bool ok=true;array<Eq4,39>a{};
 G4s(int n):n(n){if(n>=40)abort();}
 bool add(Eq4 e){if(!ok)return false;for(int i=0;i<n;i++)if(e[i]){int x=e[i];if(a[i][i]){for(int j=i;j<=n;j++)e[j]=(e[j]+(5-x)*a[i][j])%5;}else{for(int j=i;j<=n;j++)e[j]=e[j]*inv[x]%5;a[i]=e;r++;return true;}}if(e[n])ok=false;return ok;}
 long long count()const{if(!ok)return 0;long long t=1;for(int i=r;i<n;i++)t*=5;return t;}
 template<class F> void each(F f)const{if(!ok)return;Vec x(n);auto rec=[&](auto&&self,int i)->void{if(i<0){f(x);return;}if(a[i][i]){int v=a[i][n];for(int j=i+1;j<n;j++)v-=a[i][j]*x[j];x[i]=mod(v);self(self,i-1);}else for(int z=0;z<5;z++){x[i]=z;self(self,i-1);}};rec(rec,n-1);}
 G4s project(int offset)const{G4s g(n-offset);for(int i=offset;i<n;i++)if(a[i][i]){Eq4 e={};for(int j=offset;j<=n;j++)e[j-offset]=a[i][j];if(!g.add(e))abort();}return g;}
 G4s substitute(int offset,const Vec& x,int extra=0)const{G4s g(offset+extra);for(int i=0;i<offset;i++)if(a[i][i]){Eq4 e={};for(int j=0;j<offset;j++)e[j]=a[i][j];int rhs=a[i][n];for(int j=offset;j<n;j++)rhs-=a[i][j]*x[j-offset];e[offset+extra]=mod(rhs);if(!g.add(e))abort();}return g;}
};
W unit4(int i){W v={};v[i]=1;return v;}
W ext(V v){return {v[0],v[1],v[2],0};}
W emb4(const Mat& m,V u){W v={};for(int p=0;p<4;p++)for(int q=0;q<(int)m[p].size();q++)v[p]=(v[p]+m[p][q]*u[q])%5;return v;}
int code4(W v){return v[0]+5*v[1]+25*v[2]+125*v[3];}
W dec4(int n){return {n%5,n/5%5,n/25%5,n/125};}
using Rows4=array<array<W,4>,3>;
using S4=array<array<array<int,4>,4>,3>;
vector<array<int,3>> sym4;int sid4[4][4][4];
vector<pair<int,int>> pairs4;
void init4(){for(int i=0;i<4;i++)for(int j=i;j<4;j++){pairs4.push_back({i,j});for(int k=j;k<4;k++)sym4.push_back({i,j,k});}for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++){array<int,3>a={i,j,k};sort(a.begin(),a.end());sid4[i][j][k]=find(sym4.begin(),sym4.end(),a)-sym4.begin();}}
void coef4(Eq4& e,W a,W b,W c){for(int i=0;i<4;i++)if(a[i])for(int j=0;j<4;j++)if(b[j])for(int k=0;k<4;k++)if(c[k]){int h=sid4[i][j][k];e[h]=(e[h]+a[i]*b[j]*c[k])%5;}}
bool noopp(const Rows4& y,int upto){vector<W> v;for(int r=0;r<upto;r++)for(W w:y[r]){if(w==W{})return false;for(W u:v){bool opp=true;for(int i=0;i<4;i++)if((w[i]+u[i])%5)opp=false;if(opp)return false;}v.push_back(w);}return true;}
struct Sym{array<int,3> rows;array<array<int,4>,3> p;array<int,64> idx;};vector<Sym> syms;
void initSyms(){array<int,3> rows={0,1,2};do{array<int,3> m={1,2,3};do{int mp[4]={0,m[0],m[1],m[2]};for(int a=0;a<4;a++)for(int b=0;b<4;b++){int shift[3]={a,b,a^b};Sym s;s.rows=rows;for(int r=0;r<3;r++)for(int i=0;i<4;i++)s.p[r][i]=mp[i]^shift[r];for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++){int p[3];p[rows[0]]=s.p[0][i];p[rows[1]]=s.p[1][j];p[rows[2]]=s.p[2][k];s.idx[i*16+j*4+k]=p[0]*16+p[1]*4+p[2];}syms.push_back(s);}}while(next_permutation(m.begin(),m.end()));}while(next_permutation(rows.begin(),rows.end()));}
vector<int> stabilizer(const array<Rel,3>& rs){array<R,3>a={rs[0].a,rs[1].a,rs[2].a};vector<int> st;for(int j=0;j<(int)syms.size();j++){const Sym&s=syms[j];array<R,3>b;for(int r=0;r<3;r++){for(int i=0;i<4;i++)b[r][i]=a[s.rows[r]][s.p[r][i]];b[r]=norm(b[r]);}if(b<a)return {};if(b==a)st.push_back(j);}return st;}
bool least_cross(const Cross& E,const vector<int>& st){for(int j:st){for(int i=0;i<64;i++){int q=E[syms[j].idx[i]];if(q<E[i])return false;if(q>E[i])break;}}return true;}
vector<int> canonical4(const Rows4& y){vector<int> best;for(const Sym&s:syms){array<W,12> ys;Mat basis;for(int r=0;r<3;r++)for(int i=0;i<4;i++){W u=y[s.rows[r]][s.p[r][i]];ys[4*r+i]=u;if(basis.size()<4){auto n=basis;n.push_back(Vec(u.begin(),u.end()));if(rank5(n)>int(basis.size()))basis=n;}}if(basis.size()!=4)abort();
 int a[4][8]={};for(int i=0;i<4;i++){for(int j=0;j<4;j++)a[i][j]=basis[j][i];a[i][4+i]=1;}
 for(int i=0;i<4;i++){int p=i;while(p<4&&!a[p][i])p++;if(p==4)abort();for(int j=i;j<8;j++)swap(a[i][j],a[p][j]);int x=inv[a[i][i]];for(int j=i;j<8;j++)a[i][j]=a[i][j]*x%5;for(int k=0;k<4;k++)if(k!=i&&a[k][i]){int x=5-a[k][i];for(int j=i;j<8;j++)a[k][j]=(a[k][j]+x*a[i][j])%5;}}
 vector<int> key;for(W u:ys){W v={};for(int i=0;i<4;i++){for(int j=0;j<4;j++)v[i]+=a[i][4+j]*u[j];v[i]%=5;}key.push_back(code4(v));if(!best.empty()&&key.back()>best[key.size()-1]&&equal(key.begin(),key.end()-1,best.begin()))break;}if(key.size()==12&&(best.empty()||key<best))best=key;
 }return best;}
vector<int> zeroMasks;
void initMasks(){for(int m=0;m<4096;m++){int x=0;for(int i=0;i<12;i++)if(m>>i&1)x^=i+4;if(!x)zeroMasks.push_back(m);}if(zeroMasks.size()!=256)abort();}
bool moments(G4s& t,const Rows4& y){W total={};for(auto& r:y)for(W v:r)for(int p=0;p<4;p++)total[p]=(total[p]+v[p])%5;for(int m:zeroMasks){W v=total;for(int i=0;i<12;i++)if(m>>i&1)for(int p=0;p<4;p++)v[p]=mod(v[p]-2*y[i/4][i%4][p]);for(int p=0;p<4;p++)v[p]=3*v[p]%5;Eq4 e={};coef4(e,v,v,v);for(int p=0;p<4;p++)e[20+p]=v[p];e[24]=m==0?1:m==4095?4:0;if(!t.add(e))return false;}return true;}
struct Counts{long long rel=0,consistent=0,raw=0,cross=0,profiles=0,phicases=0,proj=0,massign=0,maxm=0,emb=0,slassign=0,maxsl=0,csys=0,cassign=0,maxc=0,tsys=0,moment=0;};Counts cnt;
set<vector<int>> keys;long long calibrationPass=0;void report(); long long dbgS=0,dbgC=0;
struct KeyHash{size_t operator()(const array<uint16_t,12>& a)const{size_t h=0;for(auto x:a)h=h*1000003+x+1;return h;}};unordered_set<array<uint16_t,12>,KeyHash> seen;
long long distinct=0,lowrank=0;
bool fullTensor(const G4s& t){Vec x(t.n);auto rec=[&](auto&&self,int i)->bool{if(i<0){Mat m(4,Vec(10));for(int p=0;p<4;p++)for(int h=0;h<10;h++){auto[q,r]=pairs4[h];m[p][h]=x[sid4[p][q][r]];}return rank5(m)==4;}if(t.a[i][i]){int v=t.a[i][t.n];for(int j=i+1;j<t.n;j++)v-=t.a[i][j]*x[j];x[i]=mod(v);return self(self,i-1);}for(int z=0;z<5;z++){x[i]=z;if(self(self,i-1))return true;}return false;};return rec(rec,t.n-1);}
void labeltest(const Rows4& y){array<uint16_t,12> k;for(int r=0;r<3;r++)for(int i=0;i<4;i++)k[4*r+i]=code4(y[r][i]);if(!seen.insert(k).second)return;distinct++;G4s ts(24);if(!moments(ts,y))return;cnt.moment++;if(!fullTensor(ts)){lowrank++;return;}keys.insert(canonical4(y));}
void finish4(const Rows4& in,const Frame& C,const S4& S){int c=C.r,n=20+4*c;G4s gs(n);
 for(int r=0;r<2;r++)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++){Eq4 e={};coef4(e,in[r][i],in[r][j],in[r][k]);e[n]=1;if(!gs.add(e))return;}
 for(int l=0;l<c;l++)for(int m=l+1;m<c;m++)for(int i=0;i<4;i++){Eq4 e={};for(int j=0;j<4;j++){e[20+j*c+m]=S[l][i][j];e[20+j*c+l]=mod(-S[m][i][j]);}if(!gs.add(e))return;}
 for(int r=0;r<2;r++){int oth=1-r;for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){int i=pairidx(d,s),j=pairidx(d,1^s^ell(d,k));Eq4 e={};coef4(e,in[oth][j],in[oth][j^d],in[r][k^d]);for(int p=0;p<4;p++){int u=0;for(int l=0;l<c;l++)for(int q=0;q<4;q++)u+=C.v[i][l]*S[l][p][q]*in[r][k][q];u%=5;for(int a=0;a<c;a++)e[20+p*c+a]=u*C.v[i^d][a]%5;}e[n]=1;if(!gs.add(e))return;}}
 auto proj=gs.project(20);cnt.csys++;cnt.cassign+=proj.count();cnt.maxc=max(cnt.maxc,proj.count());
 proj.each([&](const Vec& x){if(++dbgC%1000000==0)report();Mat N(4,Vec(c));for(int p=0;p<4;p++)for(int q=0;q<c;q++)N[p][q]=x[p*c+q];if(rank5(N)!=c)return;Rows4 y=in;for(int i=0;i<4;i++)y[2][i]=emb4(N,C.v[i]);if(!noopp(y,3))return;
 cnt.tsys++;labeltest(y);
 });}
vector<V> phis(int b){vector<V> out;int q=b==2?25:125;for(int i=1;i<q;i++){V v={i%5,i/5%5,i/25};int j=0;while(!v[j])j++;if(v[j]==1)out.push_back(v);}return out;}
void liftB(const Frame& A,const Frame& B,const Frame& C,const FT& F,const array<int,3>& perm,V phi,const array<int,24>* rhs=nullptr,const Mat* expected=nullptr){
 int b=B.r,c=C.r,piv=0;while(!phi[piv])piv++;int ns=7*c,nb=3*(b-1),n=ns+nb;cnt.phicases++;
 int mi[3][3];int ix=0;for(int p=0;p<3;p++)for(int j=0;j<b;j++)mi[p][j]=j==piv?-1:ns+ix++;
 int f[3][3][3]={};for(int p=0;p<3;p++)for(int j=0;j<b;j++)for(int l=0;l<c;l++)f[p][j][l]=fval(F,perm,p,B.bas[j],C.bas[l]);
 int ph[4]={};for(int i=0;i<4;i++)for(int j=0;j<b;j++)ph[i]=(ph[i]+phi[j]*B.v[i][j])%5;
 G4s g(n);
 for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){
 int i=pairidx(d,s),j=pairidx(d,1^s^ell(d,k));Eq4 e={};
 for(int l=0;l<c;l++){
 for(int h=0;h<6;h++){auto[p,q]=sym2[h];e[7*l+h]=C.v[k][l]*(A.v[i][p]*A.v[i^d][q]+(p!=q?A.v[i][q]*A.v[i^d][p]:0))%5;}
 e[7*l+6]=ph[j]*ph[j^d]*C.v[k^d][l]%5;
 }
 for(int p=0;p<3;p++){int u=0,v=0;for(int l=0;l<c;l++){for(int q=0;q<b;q++)u+=f[p][q][l]*B.v[j^d][q]*C.v[k^d][l];v+=f[p][piv][l]*C.v[k^d][l];}u%=5;v=v*ph[j]%5;
 for(int a=0;a<b;a++)if(mi[p][a]>=0)e[mi[p][a]]=(u*B.v[j][a]+v*B.v[j^d][a])%5;}
 e[n]=rhs?(*rhs)[(d-1)*8+s*4+k]:1;if(!g.add(e))return;
 }
 for(int l=0;l<c;l++)for(int a=0;a<b;a++)for(int j=a+1;j<b;j++){Eq4 e={};for(int p=0;p<3;p++){if(mi[p][a]>=0)e[mi[p][a]]=mod(f[p][j][l]-phi[j]*f[p][piv][l]);if(mi[p][j]>=0)e[mi[p][j]]=mod(phi[a]*f[p][piv][l]-f[p][a][l]);}if(!g.add(e))return;}
 auto proj=g.project(ns);cnt.proj++;cnt.massign+=proj.count();cnt.maxm=max(cnt.maxm,proj.count());
 proj.each([&](const Vec& x){Mat M(4,Vec(b));for(int j=0;j<b;j++){M[3][j]=phi[j];for(int p=0;p<3;p++)if(mi[p][j]>=0)M[p][j]=x[mi[p][j]-ns];}if(rank5(M)!=b)return;
 Rows4 y={};for(int i=0;i<4;i++){y[0][i]=ext(A.v[i]);y[1][i]=emb4(M,B.v[i]);}if(!rhs&&!noopp(y,2))return;
 auto sl=g.substitute(ns,x);
 for(int l=0;l<c;l++)for(int p=0;p<3;p++)for(int j=0;j<b;j++){Eq4 e={};for(int h=0;h<6;h++){auto[i,q]=sym2[h];if(i==p)e[7*l+h]=M[q][j];else if(q==p)e[7*l+h]=M[i][j];}e[ns]=mod(f[p][j][l]-f[p][piv][l]*phi[j]);if(!sl.add(e))return;}
 cnt.emb++;cnt.slassign+=sl.count();cnt.maxsl=max(cnt.maxsl,sl.count());if(rhs){if(expected&&M==*expected)calibrationPass++;return;}
 sl.each([&](const Vec& z){if(++dbgS%1000000==0)report();S4 S={};for(int l=0;l<c;l++){for(int h=0;h<6;h++){auto[p,q]=sym2[h];S[l][p][q]=S[l][q][p]=z[7*l+h];}for(int p=0;p<3;p++)S[l][p][3]=S[l][3][p]=f[p][piv][l];S[l][3][3]=z[7*l+6];}finish4(y,C,S);});
 });
}
void calibrate4(){Frame A{3,{0,1,2},{{{1,0,0},{0,1,0},{0,0,1},{2,3,4}}}};for(int b=2;b<=3;b++)for(int c=2;c<=3;c++){
 Frame B{b,{0,1},{{{1,0,0},{0,1,0},{2,1,0},{1,3,0}}}},C{c,{0,1},{{{1,0,0},{0,1,0},{1,2,0},{2,3,0}}}};if(b==3){B.bas.push_back(2);B.v[2][2]=1;B.v[3][2]=3;}if(c==3){C.bas.push_back(2);C.v[2][2]=1;C.v[3][2]=2;}
 Mat N={{0,1},{1,3},{2,1},{3,0}};if(c==3){N[0].push_back(1);N[1].push_back(2);N[2].push_back(0);N[3].push_back(1);}Vec t(20);for(int i=0;i<20;i++)t[i]=(i*i+3*i+4)%5;
 auto val=[&](W a,W b,W c){int s=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=0;k<4;k++)s+=t[sid4[i][j][k]]*a[i]*b[j]*c[k];return s%5;};
 for(V phi:phis(b)){int piv=0;while(!phi[piv])piv++;Mat M(4,Vec(b));int r=0;for(int j=0;j<b;j++){M[3][j]=phi[j];if(j!=piv){M[r][j]=1;M[2][j]=2;r++;}}if(rank5(M)!=b)abort();FT F={};for(int p=0;p<3;p++)for(int j=0;j<b;j++)for(int l=0;l<c;l++){V u={},v={};u[j]=v[l]=1;F[p*9+j*3+l]=val(unit4(p),emb4(M,u),emb4(N,v));}
 array<int,24> rhs={};for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){int i=pairidx(d,s),j=pairidx(d,1^s^ell(d,k));rhs[(d-1)*8+s*4+k]=(val(ext(A.v[i]),ext(A.v[i^d]),emb4(N,C.v[k]))+val(emb4(M,B.v[j]),emb4(M,B.v[j^d]),emb4(N,C.v[k^d])))%5;}
 long long old=calibrationPass;liftB(A,B,C,F,{0,1,2},phi,&rhs,&M);if(calibrationPass!=old+1){cerr<<"calibration fail "<<b<<' '<<c<<' '<<id({phi[0],phi[1],phi[2],0})<<'\n';abort();}
 }}cerr<<"positive B-lift calibrations "<<calibrationPass<<" PASS\n";cnt={};}
bool validframe(const Frame& f){for(int i=0;i<4;i++){if(f.v[i]==V{})return false;for(int j=0;j<i;j++)if(f.v[i]!=f.v[j])for(int c=2;c<5;c++){bool prop=true;for(int p=0;p<3;p++)if(f.v[i][p]!=c*f.v[j][p]%5)prop=false;if(prop)return false;}}return true;}
void report(){cerr<<"rel "<<cnt.rel<<" consistent "<<cnt.consistent<<" raw "<<cnt.raw<<" cross "<<cnt.cross<<" profiles "<<cnt.profiles<<" phi "<<cnt.phicases<<" proj "<<cnt.proj<<" M "<<cnt.massign<<" maxM "<<cnt.maxm<<" B "<<cnt.emb<<" S "<<cnt.slassign<<" maxS "<<cnt.maxsl<<" Csys "<<cnt.csys<<" C "<<cnt.cassign<<" maxC "<<cnt.maxc<<" T "<<cnt.tsys<<" moments "<<cnt.moment<<" distinct "<<distinct<<" lowrank "<<lowrank<<" keys "<<keys.size()<<'\n';}
int main(int argc,char**argv){init_sym3();init4();initSyms();initMasks();calibrate4();auto rels=make_rels();int shard=argc>1?stoi(argv[1]):0, nshards=argc>2?stoi(argv[2]):1;long long crossIndex=0,limit=argc>3?stoll(argv[3]):0;
 for(int ia=0;ia<(int)rels.size();ia++)if(rels[ia].a==rels[ia].can){
 const auto&a=rels[ia];for(int ib=0;ib<(int)rels.size();ib++)if(rels[ib].can>=a.can)for(int ic=ib;ic<(int)rels.size();ic++)if(rels[ic].can>=a.can){const auto&b=rels[ib];const auto&c=rels[ic];array<Rel,3> rs={a,b,c};auto st=stabilizer(rs);if(st.empty())continue;cnt.rel++;auto ss=solve(a,b,c);if(ss.dim<0)continue;cnt.consistent++;Gauss gs(27);gs.r=27-ss.dim;for(int i=0;i<27;i++)gs.a[i]=ss.basis[i];gs.each([&](const Vec&v){cnt.raw++;FT F;copy(v.begin(),v.end(),F.begin());if(!least_cross(physical(F,rs),st))return;if(crossIndex++%nshards!=shard)return;cnt.cross++;if(cnt.cross%500==0)report();
 array<Local,3>L={local(F,0,a),local(F,1,b),local(F,2,c)};int fr[3]={L[0].flat,L[1].flat,L[2].flat};if(*min_element(fr,fr+3)<2)abort();
 for(int r0=fr[0];r0<=3;r0++)for(int r1=fr[1];r1<=3;r1++)for(int r2=fr[2];r2<=3;r2++){int rr[3]={r0,r1,r2};int p=0;while(p<3&&rr[p]!=3)p++;if(p==3)continue;cnt.profiles++;
 for(int o=0;o<2;o++){int q=(p+1+o)%3,r=3-p-q;Frame A=frame(rs[p],L[p],3),B=frame(rs[q],L[q],rr[q]),C=frame(rs[r],L[r],rr[r]);if(!validframe(A)||!validframe(B)||!validframe(C))continue;for(V phi:phis(B.r))liftB(A,B,C,F,{p,q,r},phi);}
 }
 });if(limit&&cnt.cross>=limit){report();return 0;}}
 cerr<<"first relation "<<id(a.a)<<" complete ";report();
 }
 cerr<<"ALL CROSS INDEX "<<crossIndex<<"\n";report();ofstream out("rank4_cross_labels_"+to_string(shard)+".tsv");for(auto& k:keys){for(int x:k)out<<x<<' ';out<<'\n';}
}
