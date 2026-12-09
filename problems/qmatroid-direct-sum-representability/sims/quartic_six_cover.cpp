// F5 pointless quartics: restricted degree-six evaluation construction census.
// Models: Faber--Grantham--Howe, AllGenus3.magma list5, blob
// 684ea266a0a862882fb8412572efa652889be49b, expanded modulo 5.
// Monomials x^i y^j z^(d-i-j), i,j decreasing.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <chrono>
#include <random>
#include <cstdlib>
#include <vector>
using namespace std;
using Vec=vector<int>;using Mat=vector<Vec>;using Point=array<int,3>;using Exp=array<int,3>;
const int Q=5;
const int inv[5]={0,1,3,2,4};
const array<array<int,15>,31> curves={{
{1,0,0,0,1,0,0,0,2,0,2,1,4,0,1},
{2,0,0,0,2,1,1,0,1,0,3,0,0,0,1},
{1,0,2,0,0,1,1,0,0,2,4,0,0,1,1},
{1,0,0,0,0,1,1,0,1,0,4,2,0,0,1},
{1,0,0,0,1,0,1,0,4,0,4,0,0,1,1},
{1,0,0,0,1,0,0,1,0,0,3,4,0,3,1},
{2,0,0,0,0,4,1,0,0,0,3,1,0,1,1},
{1,0,1,0,0,0,0,3,1,3,3,0,0,0,1},
{1,0,0,1,1,0,0,2,0,0,4,0,0,1,1},
{2,0,0,0,0,1,0,1,1,0,4,0,0,2,1},
{1,0,0,0,0,0,1,0,1,0,4,0,3,0,2},
{1,1,0,0,0,1,3,0,0,0,2,0,0,0,1},
{1,1,0,0,0,0,1,0,1,0,3,0,0,0,1},
{1,0,0,3,0,1,0,0,1,0,3,0,0,0,4},
{1,0,0,0,0,1,0,0,1,0,3,0,2,0,1},
{1,0,0,2,0,0,1,0,1,0,2,0,0,0,1},
{1,1,0,0,0,1,1,0,0,0,3,0,0,0,1},
{1,1,0,0,0,0,1,0,2,0,3,0,0,0,3},
{1,0,0,3,0,0,1,0,0,0,1,0,1,0,1},
{1,1,0,0,0,0,4,0,1,0,1,0,1,0,2},
{1,0,3,4,0,4,3,0,0,0,1,0,4,3,1},
{1,1,4,0,2,0,4,2,2,1,1,1,0,4,1},
{1,1,0,0,0,2,4,0,0,0,1,0,2,0,3},
{1,1,0,4,0,1,4,0,0,0,1,0,1,0,4},
{1,4,4,3,0,3,4,0,0,4,1,4,3,4,1},
{1,3,3,0,0,0,3,0,0,3,1,3,0,3,1},
{1,0,0,1,2,1,0,2,2,0,1,0,1,0,1},
{1,0,0,1,0,0,0,0,0,0,2,0,0,0,2},
{1,0,0,1,0,1,0,0,0,0,1,0,1,0,1},
{1,0,0,0,0,0,0,0,0,0,1,0,0,0,2},
{1,0,0,0,0,0,0,0,0,0,1,0,0,0,1}
}};
int mod(int x){x%=5;return x<0?x+5:x;}
vector<Exp> exps(int d){vector<Exp> r;for(int i=d;i>=0;--i)for(int j=d-i;j>=0;--j)r.push_back({i,j,d-i-j});return r;}
int rref(Mat &a,int n,Vec *piv=nullptr){int r=0;for(int c=0;c<n&&r<(int)a.size();c++){int s=r;while(s<(int)a.size()&&!a[s][c])s++;if(s==(int)a.size())continue;swap(a[r],a[s]);int k=inv[a[r][c]];for(int j=c;j<n;j++)a[r][j]=a[r][j]*k%5;for(int i=0;i<(int)a.size();i++)if(i!=r&&a[i][c]){int l=a[i][c];for(int j=c;j<n;j++)a[i][j]=mod(a[i][j]-l*a[r][j]);}if(piv)piv->push_back(c);r++;}return r;}
int matrank(Mat a,int n){return rref(a,n);}
Mat nullspace(Mat a,int n){Vec piv;int r=rref(a,n,&piv);Mat b;for(int j=0;j<n;j++)if(find(piv.begin(),piv.end(),j)==piv.end()){Vec v(n);v[j]=1;for(int i=0;i<r;i++)v[piv[i]]=mod(-a[i][j]);b.push_back(v);}return b;}
Mat join(Mat a,const Mat &b){a.insert(a.end(),b.begin(),b.end());return a;}
int dot(const Vec&a,const Vec&b){assert(a.size()==b.size());int t=0;for(size_t i=0;i<a.size();i++)t+=a[i]*b[i];return t%5;}
Mat restrict_rows(const Mat& rows,const Mat& basis){Mat a;for(auto&r:rows){Vec v;for(auto&b:basis)v.push_back(dot(r,b));a.push_back(v);}return a;}
struct Field{
 int d,n; Vec poly; vector<Vec> add,mul; Vec frob;
 Field(int d_,Vec f):d(d_),n(1),poly(f){for(int i=0;i<d;i++)n*=5;add.assign(n,Vec(n));mul=add;frob.resize(n);
 for(int a=0;a<n;a++)for(int b=0;b<n;b++){
  Vec x=digits(a),y=digits(b),z(d),w(2*d-1);for(int i=0;i<d;i++){z[i]=(x[i]+y[i])%5;for(int j=0;j<d;j++)w[i+j]=(w[i+j]+x[i]*y[j])%5;}add[a][b]=encode(z);
  for(int k=2*d-2;k>=d;k--)for(int j=0;j<d;j++)w[k-d+j]=mod(w[k-d+j]-w[k]*poly[j]);w.resize(d);mul[a][b]=encode(w);
 }
 for(int a=0;a<n;a++){frob[a]=power(a,5);if(a){assert(power(a,n-1)==1);}}
 }
 Vec digits(int a)const{Vec x(d);for(int&i:x){i=a%5;a/=5;}return x;}
 int encode(const Vec&a)const{int r=0;for(auto i=a.rbegin();i!=a.rend();i++)r=r*5+*i;return r;}
 int power(int a,int k)const{int r=1;while(k--){r=mul[r][a];}return r;}
 int evmon(const Point&p,const Exp&e)const{int r=1;for(int i=0;i<3;i++)r=mul[r][power(p[i],e[i])];return r;}
 int eval(const Point&p,const vector<Exp>&e,const Vec&coef)const{int r=0;for(int i=0;i<(int)e.size();i++)r=add[r][mul[coef[i]][evmon(p,e[i])]];return r;}
 int partial(const Point&p,Exp e,int i)const{if(!e[i])return 0;int t=e[i]--;return mul[t%5][evmon(p,e)];}
 Point tangent(const Point&p,const Vec&f)const{auto es=exps(4);int j=0;while(!p[j])j++;assert(p[j]==1);int u=(j+1)%3,v=(j+2)%3;int a=0,b=0;for(int i=0;i<15;i++){a=add[a][mul[f[i]][partial(p,es[i],u)]];b=add[b][mul[f[i]][partial(p,es[i],v)]];}assert(a||b);Point t{};t[u]=b;t[v]=mul[4][a];return t;}
 Mat rows(const Point&p,int k,const Point* t=nullptr)const{auto es=exps(k);Mat a(d,Vec(es.size()));for(int i=0;i<(int)es.size();i++){int v=0;if(!t)v=evmon(p,es[i]);else for(int j=0;j<3;j++)v=add[v][mul[(*t)[j]][partial(p,es[i],j)]];auto z=digits(v);for(int j=0;j<d;j++)a[j][i]=z[j];}return a;}
 vector<Point> places(const Vec&f)const{auto es=exps(4);vector<Point> r;auto check=[&](Point p){if(eval(p,es,f))return;Point t=p;for(int i=1;i<=d;i++){for(int&x:t)x=frob[x];if(i<d){assert(t!=p);if(t<p)return;}else assert(t==p);}r.push_back(p);};for(int a=0;a<n;a++)for(int b=0;b<n;b++)check({1,a,b});for(int a=0;a<n;a++)check({0,1,a});check({0,0,1});return r;}
};
struct Place{Point p,t;Mat c1,c2,c3,j2,j3;};
vector<Place> getplaces(const Field& k,const Vec& f){vector<Place> r;for(auto p:k.places(f)){Point t=k.tangent(p,f);r.push_back({p,t,k.rows(p,1),k.rows(p,2),k.rows(p,3),k.rows(p,2,&t),k.rows(p,3,&t)});}return r;}

// Cover projective product sections by images U*B of every 2-space U<A.
// This is an exact rank-at-most-two tensor cover; all collisions in the
// function field have already been filtered, so each image has dimension 8.
int idxexp(const vector<Exp>& e,Exp x){auto it=find(e.begin(),e.end(),x);assert(it!=e.end());return it-e.begin();}
Vec mulpol(const Vec&a,int da,const Vec&b,int db){auto ea=exps(da),eb=exps(db),ec=exps(da+db);Vec c(ec.size());for(int i=0;i<(int)a.size();i++)if(a[i])for(int j=0;j<(int)b.size();j++)if(b[j]){Exp e;for(int k=0;k<3;k++)e[k]=ea[i][k]+eb[j][k];int k=idxexp(ec,e);c[k]=(c[k]+a[i]*b[j])%5;}return c;}
vector<Mat> pencils(){vector<Mat> r;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){
 Mat u(2,Vec(4));u[0][i]=u[1][j]=1;vector<pair<int,int>> free;for(int k=i+1;k<4;k++)if(k!=j)free.push_back({0,k});for(int k=j+1;k<4;k++)free.push_back({1,k});int n=1;for(auto p:free){(void)p;n*=5;}for(int h=0;h<n;h++){int x=h;for(auto p:free){u[p.first][p.second]=x%5;x/=5;}r.push_back(u);}}
 assert(r.size()==806);return r;}
struct Cover{
 static constexpr int N=3125, NN=N*N, P10=(NN-1)/4;
 vector<uint16_t> tab; vector<uint8_t> seen; int marked=0; vector<Mat> us;
 Cover():tab(NN),seen(NN),us(pencils()){
 for(int a=0;a<N;a++)for(int b=0;b<N;b++){int x=a,y=b,c=0,m=1;for(int j=0;j<5;j++){c+=((x%5+y%5)%5)*m;x/=5;y/=5;m*=5;}tab[a*N+b]=c;}
 // Fixed shuffle only changes performance, never coverage.
 mt19937 rng(201207);shuffle(us.begin(),us.end(),rng);
 }
 struct Code{int a,b;};
 Code b[8][5];
 Code encode(const Vec&v,int c){Code r{0,0};int m=1;for(int j=0;j<5;j++){r.a+=(v[j]*c%5)*m;r.b+=(v[j+5]*c%5)*m;m*=5;}return r;}
 inline void rec(int i,int a,int c){if(i==8){int h=a+N*c;if(!seen[h]){seen[h]=1;marked++;}return;}
 rec(i+1,a,c);for(int k=1;k<5;k++)rec(i+1,tab[a*N+b[i][k].a],tab[c*N+b[i][k].b]);}
 int run(const Mat& A,const Mat&B,const Vec&f){
 // Reduce quintic polynomials modulo F times linear forms.
 Mat relations;for(int i=0;i<3;i++){Vec v(3);v[i]=1;relations.push_back(mulpol(f,4,v,1));}Vec relp;assert(rref(relations,21,&relp)==3);
 Mat cols;for(auto&a:A)for(auto&b:B){Vec v=mulpol(a,2,b,3);for(int i=0;i<3;i++){int x=v[relp[i]];for(int j=0;j<21;j++)v[j]=mod(v[j]-x*relations[i][j]);}cols.push_back(v);}
 Mat basis=cols;Vec piv;int dim=rref(basis,21,&piv);if(dim!=10)return -dim;
 for(auto&v:cols){Vec x;for(int i:piv)x.push_back(v[i]);v=x;}
 fill(seen.begin(),seen.end(),0);marked=0;int visits=0;
 for(auto&u:us){Mat rows;for(auto&x:u)for(int j=0;j<4;j++){Vec v(10);for(int k=0;k<4;k++)if(x[k])for(int l=0;l<10;l++)v[l]=(v[l]+x[k]*cols[4*k+j][l])%5;rows.push_back(v);}assert(rref(rows,10)==8);
 for(int i=0;i<8;i++)for(int k=1;k<5;k++)b[i][k]=encode(rows[i],k);
 for(int i=7;i>=0;i--)rec(i+1,b[i][1].a,b[i][1].b);visits++;
 if(marked==P10)break;
 }
 cout<<" coverage visits="<<visits<<" holes="<<P10-marked<<flush;return P10-marked;
 }
};
int main(int argc,char**argv){int only=argc>1?atoi(argv[1]):0;int lo=argc>2?atoi(argv[2]):1,hi=argc>3?atoi(argv[3]):1000000;Cover* cover=argc>1?new Cover():nullptr;long long holes=0, full=0, residual=0;Field k2(2,{2,0}),k3(3,{1,0,1});long long numL=0,numgood=0,pairs=0,survivors=0;for(int ci=0;ci<31;ci++){if(only>0&&ci+1!=only)continue;Vec f(curves[ci].begin(),curves[ci].end());auto S=getplaces(k2,f),T=getplaces(k3,f);assert(!T.empty()); // q>=5: Weil bound N3>0.
 // No F5 points: check them directly as well as orbit assertions above.
 for(int a=0;a<5;a++)for(int b=0;b<5;b++)assert(k2.eval({1,a,b},exps(4),f));for(int a=0;a<5;a++)assert(k2.eval({0,1,a},exps(4),f));assert(k2.eval({0,0,1},exps(4),f));
 int good=0,ng=0;vector<int> counts(S.size());vector<int> star(S.size());for(size_t i=0;i<S.size();i++){auto L=nullspace(S[i].c1,3);assert(L.size()==1);int k=0;star[i]=i;for(size_t j=0;j<S.size();j++)if(matrank(restrict_rows(S[j].c1,L),1)==0){k++;if(i!=j)star[i]=j;}assert(k==1||k==2);}
 for(size_t t=0;t<T.size();t++){
   Mat c2=join(T[0].c2,t?T[t].c2:T[0].j2);Mat c3=join(T[0].c3,t?T[t].c3:T[0].j3);
   Mat B=nullspace(c3,10);assert(B.size()==4);int cr=matrank(c2,6);assert(cr>=5);if(cr!=6)continue;good++;
   vector<Mat> val,jet;for(auto&s:S){val.push_back(restrict_rows(s.c3,B));jet.push_back(restrict_rows(s.j3,B));assert(matrank(val.back(),4)==2);}
   for(size_t s=0;s<S.size();s++){
     bool collision=matrank(join(val[s],jet[s]),4)<4;
     for(size_t j=0;j<S.size()&&!collision;j++)if(j!=s&&matrank(join(val[s],val[j]),4)<4)collision=true;
     if(!collision){counts[s]++;ng++;if(cover && ng>=lo && ng<=hi){Mat A=nullspace(S[star[s]].c2,6);assert(A.size()==4);cout<<"case "<<ci+1<<":"<<t<<":"<<s<<flush;int h=cover->run(A,B,f);cout<<" result="<<h<<endl;if(h==0)full++;else{residual++;if(h>0)holes+=h;}}}
   }
 }
 numL+=T.size();numgood+=good;pairs+=good*S.size();survivors+=ng;
 cout<<ci+1<<" S="<<S.size()<<" T="<<T.size()<<" eligibleL="<<good<<" pairs="<<good*S.size()<<" function_compatible="<<ng<<"\n";
 }
 if(cover)cout<<"COVER FULL="<<full<<" residual="<<residual<<" total_holes="<<holes<<"\n";
 cout<<"TOTAL L="<<numL<<" eligibleL="<<numgood<<" pairs="<<pairs<<" function_compatible="<<survivors<<"\n";
}
