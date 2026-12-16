#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <memory>
#include <string>
#include <vector>
using namespace std; using Bits=__uint128_t;
Bits parse(const string&s){Bits x=0;for(char c:s)x=(x<<4)|(c<='9'?c-'0':c-'a'+10);return x;}
string hex128(Bits x){if(!x)return "0";string s;while(x){s+="0123456789abcdef"[(unsigned)(x&15)];x>>=4;}reverse(s.begin(),s.end());return s;}
Bits readbits(istream&f){string s;f>>s;return parse(s);}
int first(Bits x){uint64_t lo=(uint64_t)x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(x>>64));}
Bits bit(int i){return Bits(1)<<i;}
struct Vec{int a,b,c;int sum()const{return a+b+c;}int id()const{return (a*6+b)*6+c;}bool valid()const{return a>=0&&b>=0&&c>=0&&a<=5&&b<=5&&c<=5;}Vec operator+(const Vec&x)const{return {a+x.a,b+x.b,c+x.c};}Vec operator-(const Vec&x)const{return {a-x.a,b-x.b,c-x.c};}};
struct State{int t;Vec v;};struct Root{int h;Bits f;int birth;};struct Mat{int h,k,birth;vector<Bits>a;mutable Bits rows=0,cols=0;mutable bool ready=false;};using MP=shared_ptr<Mat>;
struct Model{
 int D,Q;vector<Vec>T;array<vector<State>,6>S;int lookup[6][56][216];vector<pair<int,int>> sums[6][6][128],joins[6][6][6][128];
 vector<Root> R0;vector<MP>N0,P0,C0,A0;vector<Bits>stubs;MP direct;
 Model(istream&in){
  in>>D>>Q;assert(D==5&&Q==56);T.resize(Q);for(auto&p:T)in>>p.a>>p.b>>p.c;
  for(auto &h:lookup)for(auto &t:h)fill(begin(t),end(t),-1);
  for(int h=0;h<=D;h++){int n;in>>n;S[h].resize(n);assert(n<=128);for(int i=0;i<n;i++){auto&s=S[h][i];in>>s.t>>s.v.a>>s.v.b>>s.v.c;lookup[h][s.t][s.v.id()]=i;}}
  for(int h=0;h<=D;h++)for(int k=0;h+k<=D;k++)for(int i=0;i<(int)S[h].size();i++)for(int j=0;j<(int)S[k].size();j++){
   auto p=S[h][i],q=S[k][j];if(p.t!=q.t)continue;Vec v=p.v+q.v;if(!v.valid())continue;int w=lookup[h+k][p.t][v.id()];if(w>=0)sums[h][k][i].push_back({j,w});}
  for(int h=0;h<=D;h++)for(int k=0;h+k<=D;k++)for(int d=0;h+k+d<=D;d++)for(int i=0;i<(int)S[h].size();i++){
   auto p=S[h][i];if(T[p.t].sum()!=h+k+d)continue;for(int j=0;j<(int)S[k].size();j++){auto q=S[k][j];if(p.t!=q.t)continue;Vec v=T[p.t]-p.v-q.v;if(!v.valid())continue;int w=lookup[d][p.t][v.id()];if(w>=0)joins[h][k][d][i].push_back({j,w});}}
  int n;in>>n;for(int i=0;i<n;i++){int h;in>>h;R0.push_back({h,readbits(in),-1});}
  for(auto*H:{&N0,&P0,&C0}){in>>n;for(int i=0;i<n;i++){int h,k;in>>h>>k;auto p=make_shared<Mat>(Mat{h,k,-1,vector<Bits>(S[h].size())});for(auto&x:p->a)x=readbits(in);H->push_back(p);}}
  in>>n;stubs.resize(n);for(int i=0;i<n;i++){int id;in>>id;stubs[id]=readbits(in);}
  direct=make_shared<Mat>(Mat{1,1,-1,vector<Bits>(S[1].size())});
  for(int i=0;i<(int)S[1].size();i++)for(int j=0;j<(int)S[1].size();j++){auto p=S[1][i],q=S[1][j];Vec a=T[p.t]-T[q.t];auto v=p.v,w=q.v;if(v.a==w.a&&v.b==w.b&&v.c==w.c&&gcd3(a.a,a.b,a.c)==1)direct->a[i]|=bit(j);}
  A0={direct};A0.insert(A0.end(),N0.begin(),N0.end());A0.insert(A0.end(),P0.begin(),P0.end());}
 static int gc(int a,int b){a=abs(a);b=abs(b);while(b){int r=a%b;a=b;b=r;}return a;}static int gcd3(int a,int b,int c){return gc(gc(a,b),c);}
 Bits conv(int h,int k,Bits a,Bits b)const{Bits out=0;while(a){int i=first(a);a&=a-1;for(auto [j,w]:sums[h][k][i])if(b&bit(j))out|=bit(w);}return out;}
 Root combine(Root a,Root b,int birth)const{return {a.h+b.h,conv(a.h,b.h,a.f,b.f),birth};}
 Bits finish(Root f,int h)const{Bits out=0;for(int i=0;i<(int)S[h].size();i++){auto p=S[h][i];if(T[p.t].sum()!=h+f.h)continue;Vec v=T[p.t]-p.v;if(!v.valid())continue;int w=lookup[f.h][p.t][v.id()];if(w>=0&&(f.f&bit(w)))out|=bit(i);}return out;}
 Root close(const Mat&A,Root F,int birth)const{Bits v=finish(F,A.k),out=0;for(int i=0;i<(int)A.a.size();i++)if(A.a[i]&v)out|=bit(i);return {A.h,out,birth};}
 vector<Bits> compose(const vector<Bits>&a,const vector<Bits>&b)const{vector<Bits>out(a.size());for(int i=0;i<(int)a.size();i++){Bits z=a[i],r=0;while(z){int j=first(z);z&=z-1;r|=b[j];}out[i]=r;}return out;}
 MP left(const Mat&A,Root F,int l,int birth)const{vector<Bits>j(S[A.k].size());for(int i=0;i<(int)j.size();i++){Bits z=0;for(auto [v,w]:joins[A.k][l][F.h][i])if(F.f&bit(w))z|=bit(v);j[i]=z;}return make_shared<Mat>(Mat{A.h,l,birth,compose(A.a,j)});}
 MP right(const Mat&A,const Mat&B,int birth)const{assert(A.k==B.h);return make_shared<Mat>(Mat{A.h,B.k,birth,compose(A.a,B.a)});}
 MP parallel(const Mat&A,const Mat&B,int birth)const{auto p=make_shared<Mat>(Mat{A.h+B.h,A.k+B.k,birth,vector<Bits>(S[A.h+B.h].size())});for(int i=0;i<(int)A.a.size();i++)if(A.a[i])for(auto [j,w]:sums[A.h][B.h][i])if(B.a[j])p->a[w]|=conv(A.k,B.k,A.a[i],B.a[j]);return p;}
 MP rev(const Mat&A,int birth)const{auto p=make_shared<Mat>(Mat{A.k,A.h,birth,vector<Bits>(S[A.k].size())});for(int i=0;i<(int)A.a.size();i++){Bits z=A.a[i];while(z){int j=first(z);z&=z-1;p->a[j]|=bit(i);}}return p;}
};
using RSet=array<vector<Root>,6>;using MSet=array<array<vector<MP>,6>,6>;
void prep(const Mat&m){if(m.ready)return;for(int i=0;i<(int)m.a.size();i++)if(m.a[i]){m.rows|=bit(i);m.cols|=m.a[i];}m.ready=true;}
bool sub(const Mat&a,const Mat&b){assert(a.h==b.h&&a.k==b.k);prep(a);prep(b);if((a.rows&~b.rows)||(a.cols&~b.cols))return false;Bits z=a.rows;while(z){int i=first(z);z&=z-1;if(a.a[i]&~b.a[i])return false;}return true;}
bool add(RSet&R,Root r){auto&v=R[r.h];for(auto&x:v)if(!(x.f&~r.f))return false;v.erase(remove_if(v.begin(),v.end(),[&](Root x){return !(r.f&~x.f);}),v.end());v.push_back(r);return true;}
bool add(MSet&H,MP r){auto&v=H[r->h][r->k];for(auto&x:v)if(sub(*x,*r))return false;v.erase(remove_if(v.begin(),v.end(),[&](const MP&x){return sub(*r,*x);}),v.end());v.push_back(r);return true;}
bool covered(const RSet&R,Root r){for(auto x:R[r.h])if(!(x.f&~r.f))return true;return false;}
bool covered(const MSet&H,const MP&r){for(auto&x:H[r->h][r->k])if(sub(*x,*r))return true;return false;}
vector<Root> flat(const RSet&R,int birth=-2){vector<Root>v;for(auto&x:R)for(auto r:x)if(birth==-2||r.birth==birth)v.push_back(r);return v;}
vector<MP> flat(const MSet&H,int birth=-2){vector<MP>v;for(auto&x:H)for(auto&y:x)for(auto r:y)if(birth==-2||r->birth==birth)v.push_back(r);return v;}
struct Cert{RSet R;MSet N,P,C;};
struct Count{long sum=0,close=0,nn=0,pn=0,left=0,right=0,rev=0;long total()const{return sum+close+nn+pn+left+right+rev;}void print()const{cerr<<" sum="<<sum<<" close="<<close<<" NN="<<nn<<" PN="<<pn<<" left="<<left<<" right="<<right<<" rev="<<rev<<" total="<<total();}};
template<class PutR,class PutM>Count sweep(const Model&M,const Cert&H,int birth,int outbirth,PutR putr,PutM putm){auto R=flat(H.R,birth);auto N=flat(H.N,birth),P=flat(H.P,birth),C=flat(H.C,birth),A=N;A.insert(A.end(),P.begin(),P.end());Count cnt;
 for(auto F:R){for(auto G:M.R0)if(F.h+G.h<=M.D){putr(M.combine(F,G,outbirth));cnt.sum++;}for(auto a:M.A0)if(a->k+F.h<=M.D){putr(M.close(*a,F,outbirth));cnt.close++;for(int l=1;a->k+F.h+l<=M.D;l++){putm('C',M.left(*a,F,l,outbirth));cnt.left++;}}}
 for(auto a:A){for(auto F:M.R0)if(a->k+F.h<=M.D){putr(M.close(*a,F,outbirth));cnt.close++;for(int l=1;a->k+F.h+l<=M.D;l++){putm('C',M.left(*a,F,l,outbirth));cnt.left++;}}for(auto c:M.C0)if(c->k==a->h){putm('N',M.right(*c,*a,outbirth));cnt.right++;}}
 for(auto a:N){putm('N',M.rev(*a,outbirth));cnt.rev++;for(auto b:M.N0)if(a->h+b->h<=M.D&&a->k+b->k<=M.D){putm('N',M.parallel(*a,*b,outbirth));cnt.nn++;}for(auto b:M.P0)if(a->h+b->h<=M.D&&a->k+b->k<=M.D){putm('P',M.parallel(*a,*b,outbirth));cnt.pn++;}auto b=M.direct;if(a->h+b->h<=M.D&&a->k+b->k<=M.D){putm('P',M.parallel(*a,*b,outbirth));cnt.pn++;}}
 for(auto a:P){putm('P',M.rev(*a,outbirth));cnt.rev++;for(auto b:M.N0)if(a->h+b->h<=M.D&&a->k+b->k<=M.D){putm('P',M.parallel(*a,*b,outbirth));cnt.pn++;}}
 for(auto c:C)for(auto a:M.A0)if(c->k==a->h){putm('N',M.right(*c,*a,outbirth));cnt.right++;}return cnt;}
void save(const Cert&H,const string&path){ofstream f(path);auto r=flat(H.R);f<<r.size()<<'\n';for(auto x:r)f<<x.h<<' '<<hex128(x.f)<<'\n';for(auto*X:{&H.N,&H.P,&H.C}){auto v=flat(*X);f<<v.size()<<'\n';for(auto x:v){f<<x->h<<' '<<x->k;for(auto b:x->a)f<<' '<<hex128(b);f<<'\n';}}}
void verify(const Model&M,const Cert&H,int T){assert(covered(H.R,{1,M.stubs[T],-1}));auto putr=[&](Root r){if(!covered(H.R,r)){cerr<<"root closure fail\n";abort();}};auto putm=[&](char c,const MP&r){const MSet&X=c=='N'?H.N:c=='P'?H.P:H.C;if(!covered(X,r)){cerr<<"net closure fail "<<c<<" "<<r->h<<" "<<r->k<<"\n";abort();}};auto cnt=sweep(M,H,-2,-1,putr,putm);cerr<<"VERIFY";cnt.print();cerr<<'\n';}
void checksecond(const Model&M,const Cert&H,int T){long tests=0;map<int,int>bad;for(auto r:flat(H.R))if(r.h+1<=M.D)for(int j=0;j<(int)M.stubs.size();j++){if((T>=12&&T<15&&j>=15)||(T>=15&&j>=12&&j<15))continue;tests++;if(!(M.finish(r,1)&M.stubs[j])){bad[j]++;cerr<<"PAIR REJECT type "<<T<<","<<j<<" h="<<r.h<<" mask="<<hex128(r.f)<<'\n';}}cerr<<"PAIR TESTS "<<tests<<" failures ";for(auto [j,n]:bad)cerr<<j<<":"<<n<<" ";cerr<<'\n';}
int main(int argc,char**argv){if(argc<3)return 1;ifstream f(argv[1]);assert(f);auto mm=make_unique<Model>(f);auto&M=*mm;int T=stoi(argv[2]);string path=argc>3?argv[3]:"marked_cert.txt";Cert H;add(H.R,{1,M.stubs[T],0});auto start=chrono::steady_clock::now();for(int it=0;it<100;it++){cerr<<"TYPE "<<T<<" round "<<it<<" R/N/P/C "<<flat(H.R).size()<<"/"<<flat(H.N).size()<<"/"<<flat(H.P).size()<<"/"<<flat(H.C).size()<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';bool changed=false;auto putr=[&](Root r){changed|=add(H.R,r);};auto putm=[&](char c,const MP&r){changed|=add(c=='N'?H.N:c=='P'?H.P:H.C,r);};auto cnt=sweep(M,H,it,it+1,putr,putm);cerr<<"ops";cnt.print();cerr<<'\n';if(!changed){save(H,path);cerr<<"CLOSED\n";verify(M,H,T);checksecond(M,H,T);return 0;}}cerr<<"ROUND LIMIT\n";return 2;}
