#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <functional>
#include <map>
#include <set>
#include <string>
// Independent rank-(2,3,3) certificate. All linear systems are over F5.
// See im-results/kernel-233-agent94.md for the completeness proof.
using namespace std;
using Vec=vector<int>;using R=array<Vec,4>;
int mod(int a){a%=5;return a<0?a+5:a;} int inv(int a){static int t[]={0,1,3,2,4};return t[a];}
struct Sys {
 int n; vector<Vec> p; bool ok=true;int rank=0;
 Sys(int n):n(n),p(n){}
 bool add(Vec a){if(!ok)return false;for(int j=0;j<n;j++)if(a[j]){if(p[j].empty()){int z=inv(a[j]);for(int k=j;k<=n;k++)a[k]=mod(a[k]*z);p[j]=move(a);rank++;return true;}int z=a[j];for(int k=j;k<=n;k++)a[k]=mod(a[k]-z*p[j][k]);}return ok=(a[n]==0);}
 void sols(function<void(const Vec&)> f)const {if(!ok)return;Vec x(n);function<void(int)>rec=[&](int j){if(j<0){f(x);return;}if(p[j].empty()){for(int z=0;z<5;z++){x[j]=z;rec(j-1);}}else{int v=p[j][n];for(int k=j+1;k<n;k++)v-=p[j][k]*x[k];x[j]=mod(v);rec(j-1);}};rec(n-1);}
 vector<Vec> kernel()const {vector<Vec> out;for(int j=0;j<n;j++)if(p[j].empty()){Vec x(n);x[j]=1;for(int i=n-1;i>=0;i--)if(!p[i].empty()){int s=0;for(int k=i+1;k<n;k++)s+=p[i][k]*x[k];x[i]=mod(-s);}out.push_back(x);}return out;}
};
Vec unit(int n,int i){Vec x(n);x[i]=1;return x;}
Vec decode(int n,int a){Vec x(n);for(int&i:x){i=a%5;a/=5;}return x;}
int vrank(const vector<Vec>&xs,int d){Sys s(d);for(auto x:xs){x.push_back(0);s.add(x);}return s.rank;}
int id2(int d,int i,int j){if(i>j)swap(i,j);return i*d-i*(i-1)/2+j-i;}
int n2(int d){return d*(d+1)/2;}
int id3(int d,int i,int j,int k){array<int,3>a{i,j,k};sort(a.begin(),a.end());int z=0;for(i=0;i<d;i++)for(j=i;j<d;j++)for(k=j;k<d;k++,z++)if(a==array<int,3>{i,j,k})return z;abort();}
int n3(int d){return d*(d+1)*(d+2)/6;}
void coeff3(Vec&v,int off,const Vec&a,const Vec&b,const Vec&c,int f=1){int d=a.size();for(int i=0;i<d;i++)if(a[i])for(int j=0;j<d;j++)if(b[j])for(int k=0;k<d;k++)if(c[k]){int l=off+id3(d,i,j,k);v[l]=mod(v[l]+f*a[i]*b[j]*c[k]);}}
bool valid(const R&r){int d=r[0].size(),eq=0;for(int i=0;i<4;i++){if(r[i]==Vec(d))return false;for(int j=i+1;j<4;j++){if(r[i]==r[j]){if(++eq>1)return false;continue;}for(int k=2;k<5;k++){Vec x=r[i];for(int&v:x)v=mod(v*k);if(x==r[j])return false;}}}Sys s(n3(d));for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++){Vec v(n3(d)+1);v.back()=1;coeff3(v,0,r[i],r[j],r[k]);s.add(v);}return s.ok;}
R norm(const R&r){int d=r[0].size();vector<Vec>b;for(auto x:r){auto y=b;y.push_back(x);if(vrank(y,d)>(int)b.size())b.push_back(x);}assert((int)b.size()==d);R ret;for(int l=0;l<4;l++){Sys s(d);for(int i=0;i<d;i++){Vec v(d+1);for(int j=0;j<d;j++)v[j]=b[j][i];v[d]=r[l][i];s.add(v);}assert(s.rank==d&&s.ok);s.sols([&](auto x){ret[l]=x;});}return ret;}
vector<R> rows2(){vector<R>r;for(int a=1;a<25;a++){for(int b=1;b<25;b++){R x={unit(2,0),unit(2,1),decode(2,a),decode(2,b)};if(valid(x))r.push_back(x);}R x={unit(2,0),unit(2,0),unit(2,1),decode(2,a)};if(valid(x))r.push_back(x);}sort(r.begin(),r.end());assert(r.size()==288);return r;}
vector<R> rows3(){set<R>r;for(int j=0;j<4;j++)for(int a=1;a<125;a++){R x;int t=0;for(int i=0;i<4;i++)x[i]=i==j?decode(3,a):unit(3,t++);if(valid(x))r.insert(norm(x));}assert(r.size()==134);return {r.begin(),r.end()};}
int low(int d,int i){return i!=0&&i!=d;}
pair<int,int> pairidx(int d,int s){for(int i=0;i<4;i++)if(low(d,i)==s)return {i,i^d};abort();}
void crosscoef(Vec&v,const R&A,const R&B,const R&C,int i,int j,int k){int n=B[0].size(),p=C[0].size();for(int a=0;a<(int)A[0].size();a++)if(A[i][a])for(int b=0;b<n;b++)if(B[j][b])for(int c=0;c<p;c++)if(C[k][c]){int l=(a*n+b)*p+c;v[l]=mod(v[l]+A[i][a]*B[j][b]*C[k][c]);}}
Sys cross(const R&A,const R&B,const R&C){int n=A[0].size()*B[0].size()*C[0].size();Sys s(n);for(int i=0;i<4;i++)for(int j=0;j<4;j++){Vec v(n+1);v[n]=1;crosscoef(v,A,B,C,i,j,i^j);if(!s.add(v))return s;}for(int j=0;j<4;j++)for(int k=0;k<4;k++){Vec v(n+1);v[n]=2;for(int h=0;h<4;h++)crosscoef(v,A,B,C,h,j^h,k^h);if(!s.add(v))return s;}return s;}
void paircoef(Vec&v,int off,const Vec&a,const Vec&b,const Vec&c){int d=a.size(),m=n2(d);for(int i=0;i<d;i++)if(a[i])for(int j=0;j<d;j++)if(b[j])for(int k=0;k<(int)c.size();k++)if(c[k]){int l=off+k*m+id2(d,i,j);v[l]=mod(v[l]+a[i]*b[j]*c[k]);}}
Sys g4(const R&X,const R&Y,const R&Z){int m=Y[0].size()*n2(X[0].size()),n=m+Y[0].size()*n2(Z[0].size());Sys s(n);for(int d=1;d<4;d++)for(int k=0;k<4;k++)for(int q=0;q<2;q++){auto[i,j]=pairidx(d,q);auto[l,r]=pairidx(d,1^q^low(d,k));Vec v(n+1);v[n]=1;paircoef(v,0,X[i],X[j],Y[k]);paircoef(v,m,Z[l],Z[r],Y[k^d]);if(!s.add(v))return s;}return s;}
vector<array<int,4>> perms(){vector<array<int,4>>out;array<int,4>p{0,1,2,3};do{out.push_back(p);}while(next_permutation(p.begin(),p.end()));return out;}
vector<array<int,24>> transforms(const vector<R>&rows,const vector<array<int,4>>&ps){vector<array<int,24>>t(rows.size());for(int i=0;i<(int)rows.size();i++)for(int j=0;j<24;j++){R r;for(int k=0;k<4;k++)r[k]=rows[i][ps[j][k]];r=norm(r);auto p=lower_bound(rows.begin(),rows.end(),r);assert(p!=rows.end()&&*p==r);t[i][j]=p-rows.begin();}return t;}
struct Orbit {int a,b,c;Vec K;Sys G;Orbit(int a,int b,int c,Vec K,Sys G):a(a),b(b),c(c),K(K),G(G){} };

// A relation (x,y) in the kernel of B+C must annihilate both contractions.
bool kill(Sys&s,const Vec&K,const Vec&r){for(int a=0;a<2;a++)for(int i=0;i<6;i++){
 Vec v(25);int k=0;
 if(i<3){for(int j=0;j<3;j++){v[6*a+id2(3,i,j)]=r[j];k+=K[9*a+3*i+j]*r[3+j];}}
 else{for(int j=0;j<3;j++){v[12+6*a+id2(3,i-3,j)]=r[3+j];k+=K[9*a+3*j+i-3]*r[j];}}
 v[24]=mod(-k);if(!s.add(v))return false;
 }return true;}
vector<Vec> relLines(){vector<Vec>out;for(int a=1;a<15625;a++){auto r=decode(6,a);int p=0;while(!r[p])p++;if(r[p]!=1||p>=3||!(r[3]||r[4]||r[5]))continue;out.push_back(r);}assert(out.size()==3844);sort(out.begin(),out.end());return out;}
bool indepParts(const Vec&r,const Vec&s){for(int a:{0,3}){bool ok=false;for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)if(mod(r[a+i]*s[a+j]-r[a+j]*s[a+i]))ok=true;if(!ok)return false;}return true;}
Vec normalLine(Vec r){for(int x:r)if(x){int k=inv(x);for(int&v:r)v=mod(v*k);return r;}return r;}
bool canonPair(const Vec&r,const Vec&s){for(int i=1;i<5;i++){Vec v(6);for(int j=0;j<6;j++)v[j]=mod(r[j]+i*s[j]);v=normalLine(v);if(v<s)return false;}return true;}

int block(const Vec&K,const Vec&M,int a,int i,int j){if(i>j)swap(i,j);if(j<3)return M[6*a+id2(3,i,j)];if(i>=3)return M[12+6*a+id2(3,i-3,j-3)];return K[9*a+3*i+j-3];}
struct Emb {int d; vector<Vec> basis; vector<int> free; vector<Vec> Z; R B,C;};
Emb quotient(const vector<Vec>&rels,const R&B,const R&C,const Vec&K,const Vec&M){Sys s(6);for(auto r:rels){r.push_back(0);s.add(r);}auto q=s.kernel();int d=q.size();vector<Vec> basis(6,Vec(d));vector<int>free;for(int i=0;i<6;i++)if(s.p[i].empty())free.push_back(i);for(int i=0;i<6;i++)for(int j=0;j<d;j++)basis[i][j]=q[j][i];vector<Vec>Z(2,Vec(n2(d)));for(int a=0;a<2;a++)for(int i=0;i<d;i++)for(int j=i;j<d;j++)Z[a][id2(d,i,j)]=block(K,M,a,free[i],free[j]);R bb,cc;for(int i=0;i<4;i++){bb[i]=cc[i]=Vec(d);for(int j=0;j<3;j++)for(int k=0;k<d;k++){bb[i][k]=mod(bb[i][k]+B[i][j]*basis[j][k]);cc[i][k]=mod(cc[i][k]+C[i][j]*basis[3+j][k]);}}return {d,basis,free,Z,bb,cc};}
void coeffA(Vec&v,int d,const R&A,const vector<Vec>&Z,int i,int j,const Vec&b){int off=n3(d);for(int a=0;a<2;a++)for(int c=0;c<2;c++)for(int k=0;k<d;k++)for(int l=0;l<d;l++){int p=off+c*d+k;v[p]=mod(v[p]+A[i][a]*A[j][c]*Z[a][id2(d,k,l)]*b[l]);}}
Sys extend4(const Emb&e,const R&A,vector<Vec>*raw=nullptr){int d=4,off=n3(d),n=off+2*d;Sys s(n);for(const R*X:{&e.B,&e.C})for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++){Vec v(n+1);v[n]=1;coeff3(v,0,(*X)[i],(*X)[j],(*X)[k]);if(raw)raw->push_back(v);if(!s.add(v))return s;}
 for(int l=0;l<d;l++){Vec v(n+1);for(int k=0;k<d;k++){v[off+k]=mod(-e.Z[1][id2(d,k,l)]);v[off+d+k]=e.Z[0][id2(d,k,l)];}if(raw)raw->push_back(v);if(!s.add(v))return s;}
 for(int q=0;q<2;q++){const R&X=q?e.B:e.C;const R&Y=q?e.C:e.B;for(int d0=1;d0<4;d0++)for(int k=0;k<4;k++)for(int p=0;p<2;p++){auto[i,j]=pairidx(d0,p);auto[l,r]=pairidx(d0,1^p^low(d0,k));Vec v(n+1);v[n]=1;coeff3(v,0,X[i],X[j],Y[k]);coeffA(v,d,A,e.Z,l,r,Y[k^d0]);if(raw)raw->push_back(v);if(!s.add(v))return s;}}
 return s;}
int main(int argc,char**argv){bool dump=argc>1&&string(argv[1])=="--cert";auto A=rows2();auto B=rows3();auto ps=perms();auto ta=transforms(A,ps),tb=transforms(B,ps);vector<array<int,3>> group;for(int p=0;p<24;p++)for(int q=0;q<24;q++){int a=ps[p][0],b=ps[q][0];bool ok=true;for(int i=0;i<4;i++)if((ps[p][i]^a)!=(ps[q][i]^b))ok=false;if(!ok)continue;array<int,4>r;for(int i=0;i<4;i++)r[i]=ps[p][i]^b;int c=find(ps.begin(),ps.end(),r)-ps.begin();assert(c<24);group.push_back({p,q,c});}assert(group.size()==96);uint64_t total=0,passed=0;map<array<int,2>,uint64_t>hist;vector<Orbit>orb;int ac=0;
 for(int a=0;a<(int)A.size();a++){if(*min_element(ta[a].begin(),ta[a].end())!=a)continue;ac++;for(int b=0;b<(int)B.size();b++)for(int c=b;c<(int)B.size();c++){bool ok=true;for(auto g:group)if(ta[a][g[0]]==a){int x=tb[b][g[1]],y=tb[c][g[2]];if(x>y)swap(x,y);if(pair<int,int>{x,y}<pair<int,int>{b,c}){ok=false;break;}}if(!ok)continue;total++;auto s=cross(A[a],B[b],B[c]);if(!s.ok)continue;auto g=g4(B[b],A[a],B[c]);if(!g.ok)continue;if(!g4(A[a],B[b],B[c]).ok||!g4(A[a],B[c],B[b]).ok)continue;passed++;hist[{s.n-s.rank,g.n-g.rank}]++;s.sols([&](const Vec&K){orb.emplace_back(a,b,c,K,g);});}}
 assert(ac==20&&total==30020&&passed==38&&orb.size()==150);
 cout<<"A orbits "<<ac<<"; triple orbits "<<total<<"; G2-G4 pass "<<passed<<"; K assignments "<<orb.size()<<"\n";for(auto [k,v]:hist)cout<<"cross free "<<k[0]<<" G4A free "<<k[1]<<" orbits "<<v<<"\n";
 auto lines=relLines();uint64_t goodlines=0,good2=0,sol2=0,ext4sol=0,ext4ok=0;map<int,uint64_t>commonhist,ext4hist;map<int,uint64_t>hist2;int oi=0;for(auto &o:orb){vector<pair<Vec,Sys>>lr;for(auto&r:lines){auto s=o.G;if(kill(s,o.K,r))lr.emplace_back(r,move(s));}goodlines+=lr.size();uint64_t n2=0;for(int i=0;i<(int)lr.size();i++)for(int j=i+1;j<(int)lr.size();j++)if(indepParts(lr[i].first,lr[j].first)&&canonPair(lr[i].first,lr[j].first)){auto s=lr[i].second;if(!kill(s,o.K,lr[j].first))continue;good2++;n2++;hist2[s.n-s.rank]++;uint64_t n=1;for(int k=0;k<s.n-s.rank;k++)n*=5;sol2+=n;s.sols([&](const Vec&M){Sys ker(6);for(int a=0;a<2;a++)for(int i=0;i<6;i++){Vec v(7);for(int j=0;j<6;j++)v[j]=block(o.K,M,a,i,j);ker.add(v);}commonhist[6-ker.rank]++;auto em=quotient({lr[i].first,lr[j].first},B[o.b],B[o.c],o.K,M);assert(em.d==4);vector<Vec> raw;auto ex=extend4(em,A[o.a],&raw);if(dump){cout<<"PARAM ";for(auto&r:A[o.a])for(int v:r)cout<<v;cout<<" ";for(auto&r:em.B)for(int v:r)cout<<v;cout<<" ";for(auto&r:em.C)for(int v:r)cout<<v;cout<<" ";for(auto&r:em.Z)for(int v:r)cout<<v;cout<<"\n";cout<<"CERT "<<raw.size()<<"\n";for(auto&r:raw){for(int v:r)cout<<v;cout<<"\n";}}if(ex.ok){ext4hist[ex.n-ex.rank]++;ex.sols([&](const Vec&x){ext4sol++;assert(all_of(x.begin()+20,x.end(),[](int v){return v==0;}));});}});}if(dump&&(lr.size()||n2))cout<<"case "<<oi<<" local "<<o.a<<","<<o.b<<","<<o.c<<" good lines "<<lr.size()<<" good2 "<<n2<<"\n";oi++;}cout<<"good lines "<<goodlines<<" good2 "<<good2<<" affine M,N assignments "<<sol2<<"\n";for(auto [k,v]:hist2)cout<<"free "<<k<<" count "<<v<<"\n";for(auto[k,v]:commonhist)cout<<"common kernel dim "<<k<<" assignments "<<v<<"\n";for(auto[k,v]:ext4hist)cout<<"extension4 free "<<k<<" count "<<v<<"\n";assert(goodlines==36331&&good2==13&&sol2==29);assert(commonhist.size()==1&&commonhist[2]==29);assert(ext4hist.size()==1&&ext4hist[0]==21&&ext4sol==21&&ext4ok==0);cout<<"extension4 affine assignments "<<ext4sol<<"; all A frame coordinates zero\n";

}
