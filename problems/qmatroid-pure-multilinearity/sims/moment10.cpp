// Doubly-even exterior-coordinate necessary condition for square binary AU(3,7).
#include <array>
#include <algorithm>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <random>
#include <set>
#include <vector>
using namespace std;
using Mat=uint64_t;using Vec=bitset<128>;using Tab=array<int,128>;
const int N=49,NUM=N+N*(N-1)/2;
using Poly=bitset<NUM>;
Mat ident(){Mat x=0;for(int i=0;i<7;i++)x|=Mat(1<<i)<<(7*i);return x;}
int act(Mat a,int w){int x=0;while(w){int k=__builtin_ctz(w);w&=w-1;x^=(a>>(7*k))&127;}return x;}
Tab tab(Mat a){Tab t{};for(int w=1;w<128;w++){int k=__builtin_ctz(w);t[w]=t[w^(1<<k)]^((a>>(7*k))&127);}return t;}
Mat pack(const Tab&t){Mat a=0;for(int k=0;k<7;k++)a|=Mat(t[1<<k])<<(7*k);return a;}
Mat mul(Mat a,Mat b){Mat c=0;for(int i=0;i<7;i++)c|=Mat(act(a,(b>>(7*i))&127))<<(7*i);return c;}
Mat comp(int p){Mat a=0;for(int k=0;k<6;k++)a|=Mat(1<<(k+1))<<(7*k);a|=Mat(p^128)<<42;return a;}
int binrank(vector<int> v){int p[7]={},r=0;for(int x:v)while(x){int k=__builtin_ctz(x);if(p[k])x^=p[k];else{p[k]=x;r++;break;}}return r;}
vector<Mat> span(const vector<Mat>&b){vector<Mat> v{0};for(Mat x:b){int n=v.size();for(int i=0;i<n;i++)v.push_back(x^v[i]);}return v;}
vector<int> masks(int k){vector<int> v;for(int x=1;x<128;x++)if(__builtin_popcount(x)==k)v.push_back(x);return v;}
// Greedy randomized full-column backtracking, used only to sample heads.
Mat extend(const vector<Mat>& b,mt19937_64 &rng){auto vs=span(b);vector<Tab> tv;for(Mat x:vs)tv.push_back(tab(x));Tab y{};auto rec=[&](auto&&self,int n)->bool{if(n==128)return true;vector<int> a;for(int c=0;c<128;c++){bool ok=true;for(int z=0;z<n;z++)for(auto&t:tv)if((y[z]^c)==t[z+n]){ok=false;break;}if(ok)a.push_back(c);}shuffle(a.begin(),a.end(),rng);for(int c:a){for(int z=0;z<n;z++)y[z+n]=y[z]^c;if(self(self,n*2))return true;}return false;};assert(rec(rec,1));return pack(y);}
// Exterior coordinates of w wedge A w wedge B w as 128-bit truth vectors.
array<Vec,128> wedge3(Mat A,Mat B){array<Vec,128> f{};auto ms=masks(3);for(int w=1;w<128;w++){int a=act(A,w),b=act(B,w);for(int s:ms)if(binrank({w&s,a&s,b&s})==3)f[s].set(w);}return f;}
array<array<Vec,N>,35> linearCoords(Mat A,Mat B){auto f=wedge3(A,B);auto ms=masks(4);array<array<Vec,N>,35> z{};array<Vec,7> xp{};for(int k=0;k<7;k++)for(int w=0;w<128;w++)if(w>>k&1)xp[k].set(w);for(int i=0;i<35;i++)for(int j=0;j<7;j++)if(ms[i]>>j&1)for(int k=0;k<7;k++)z[i][7*k+j]=f[ms[i]^(1<<j)]&xp[k];return z;}
int mon(int i,int j){if(i==j)return i;if(i>j)swap(i,j);return N+i*(2*N-i-1)/2+(j-i-1);}
vector<Poly> equations(Mat A,Mat B){auto z=linearCoords(A,B);vector<Poly> e;for(int i=0;i<35;i++){Poly p;for(int a=0;a<N;a++){assert(z[i][a].count()%2==0);if((z[i][a].count()/2)%2)p.set(a);for(int b=a+1;b<N;b++)if((z[i][a]&z[i][b]).count()%2)p.set(mon(a,b));}e.push_back(p);for(int j=i+1;j<35;j++){Poly p;for(int a=0;a<N;a++){if((z[i][a]&z[j][a]).count()%2)p.set(a);for(int b=a+1;b<N;b++)if(((z[i][a]&z[j][b]).count()^(z[i][b]&z[j][a]).count())%2)p.set(mon(a,b));}e.push_back(p);}}return e;}
int high(const Poly&p){for(int i=NUM-1;i>=0;i--)if(p[i])return i;return -1;}
vector<Poly> reduce(const vector<Poly>&es){vector<Poly>b(NUM);for(Poly p:es)for(int i=high(p);i>=0;i=high(p)){if(b[i].any())p^=b[i];else{b[i]=p;break;}}return b;}
bool eval(const Poly&p,Mat x){for(int i=0;i<N;i++)if(x>>i&1){}bool v=false;for(int i=0;i<N;i++)if(x>>i&1){v^=p[i];for(int j=i+1;j<N;j++)if(x>>j&1)v^=p[mon(i,j)];}return v;}
bool valid(Mat A,Mat B,Mat C){auto vs=span({ident(),A,B});for(int w=1;w<128;w++)for(Mat x:vs)if(act(x,w)==act(C,w))return false;return true;}
void smt(const vector<Poly>&b,Mat A,Mat B,const string&fn){ofstream o(fn);o<<"(set-option :timeout 120000)\n(set-logic QF_BV)\n";for(int i=0;i<N;i++)o<<"(declare-fun x"<<i<<" () Bool)\n";for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)o<<"(define-fun y"<<mon(i,j)<<" () Bool (and x"<<i<<" x"<<j<<"))\n";for(auto&p:b)if(p.any()){o<<"(assert (not (xor false";for(int i=0;i<NUM;i++)if(p[i])o<<" "<<(i<N?"x":"y")<<i;o<<")))\n";}
 // Fix the shift by <I,A,B> using three linearly independent coordinate functionals.
 auto s=span({ident(),A,B});vector<int> chosen;for(int i=0;i<N;i++){int old=chosen.size();vector<int> rows;for(int j:chosen)rows.push_back(((ident()>>j)&1)|(((A>>j)&1)<<1)|(((B>>j)&1)<<2));rows.push_back(((ident()>>i)&1)|(((A>>i)&1)<<1)|(((B>>i)&1)<<2));if(binrank(rows)>old)chosen.push_back(i);if(chosen.size()==3)break;}assert(chosen.size()==3);for(int i:chosen)o<<"(assert (not x"<<i<<"))\n";
 for(int w=1;w<128;w++)for(Mat r:s){int v=act(r,w);o<<"(assert (or";for(int j=0;j<7;j++){o<<" ";if(v>>j&1)o<<"(not ";o<<"(xor false";for(int k=0;k<7;k++)if(w>>k&1)o<<" x"<<(7*k+j);o<<")";if(v>>j&1)o<<")";}o<<"))\n";}
 o<<"(check-sat)\n";}
int main(int argc,char**argv){mt19937_64 rng(2026120910);Mat A=comp(131);assert(binrank({1,act(A,1),act(mul(A,A),1)})==3);int n=argc>1?atoi(argv[1]):5;for(int i=0;i<n;i++){Mat B=i==0?mul(A,A):extend({ident(),A},rng);auto es=equations(A,B);auto bs=reduce(es);int r=0,l=0;for(int j=0;j<NUM;j++)if(bs[j].any()){r++;if(j<N)l++;}Mat C=i==0?mul(B,A):extend({ident(),A,B},rng);assert(valid(A,B,C));int fails=0;for(auto&p:es)fails+=eval(p,C);cout<<"case "<<i<<" A "<<A<<" B "<<B<<" C "<<C<<" quad-rank "<<r<<" linear-rank "<<l<<" sample-fails "<<fails<<"\n";cout.flush();if(i==0){assert(fails==0);for(int j=0;j<7;j++){Mat D=ident();for(int k=0;k<j;k++)D=mul(D,A);for(auto&p:es)assert(!eval(p,D));}}smt(bs,A,B,"m"+to_string(i)+".smt2");}}
