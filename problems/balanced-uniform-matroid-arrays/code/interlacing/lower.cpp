#include "matching.hpp"
#include <fstream>
#include <sstream>
#include <chrono>
#include <cassert>
#ifdef NDEBUG
#error Assertions must be enabled
#endif
using std::vector;using std::cerr;using std::cout;
inline void am(Z &a,const Z&b,const Z&c){mpz_addmul(a.get_mpz_t(),b.get_mpz_t(),c.get_mpz_t());}
inline void sm(Z &a,const Z&b,const Z&c){mpz_submul(a.get_mpz_t(),b.get_mpz_t(),c.get_mpz_t());}
V timeslinear(const V& a,const Z&b,const Z&c){V v(a.size()+1);for(size_t i=0;i<a.size();i++){am(v[i],a[i],b);am(v[i+1],a[i],c);}return v;}
struct Data{int N,M;vector<V> R,D;Data(int n,int m):N(n),M(m){vector<V> f(4*M+1);f[0]=V{Z(1)};for(int a=1;a<=4*M;a++)f[a]=timeslinear(f[a-1],Z(N-a+1),Z(1));for(int k=0;k<=M;k++){auto ms=matches(k);V r(4*k+1),d(std::max(1,4*k));for(int p=0;p<(int)ms.size();p++){int m=4*k-p;for(int j=0;j<=m;j++)am(r[j],ms[p],f[m][j]);if(m){Z a=ms[p]*m;for(int j=0;j<m;j++)am(d[j],a,f[m-1][j]);}}R.push_back(std::move(r));D.push_back(std::move(d));}}};
V dcoeff(int N,int s){V v{Z(1)};for(int i=0;i<4;i++)v=timeslinear(v,Z(16*N-s),Z(16));return v;}
Z pow4(int a){Z z=a;z*=z;z*=z;return z;}
int parity(int M,int sign){return ((M&1)?-1:1)==sign?M+1:M;}
int verify_endpoint(const Data&d,int s,int y,int M,int sg){V A{d.R[0][0]},D4=dcoeff(d.N,s);Z w=pow4(y),wp=1;for(int k=1;k<=M;k++){wp*=w;V next(4*k+1);Z k4=pow4(k);V b=D4;for(Z &x:b)x*=k4;for(int i=0;i<(int)A.size();i++)for(int j=0;j<5;j++)am(next[i+j],A[i],b[j]);for(int i=0;i<(int)d.R[k].size();i++)if(k&1)sm(next[i],d.R[k][i],wp);else am(next[i],d.R[k][i],wp);A=std::move(next);}int bad=0;for(auto &a:A)if(sgn(a)!=sg)bad++;return bad;}
int verify_band(const Data&d,int s,int lo,int hi,int M,int sg){vector<V> A(1,V(1));V D4=dcoeff(d.N,s),wpoly{Z(1)};Z wl=pow4(lo),wh=pow4(hi);for(int k=1;k<=M;k++){wpoly=timeslinear(wpoly,wl,wh);vector<V> next(k+1,V(4*k));V b=D4;Z k4=pow4(k);for(Z&x:b)x*=k4;for(int j=0;j<(int)A.size();j++){V tmp(4*k);for(int i=0;i<(int)A[j].size();i++)for(int h=0;h<5;h++)if(i+h<4*k)am(tmp[i+h],A[j][i],b[h]);for(int i=0;i<4*k;i++){next[j][i]+=tmp[i];next[j+1][i]+=tmp[i];}}for(int j=0;j<=k;j++)for(int i=0;i<(int)d.D[k].size();i++)if(k&1)sm(next[j][i],d.D[k][i],wpoly[j]);else am(next[j][i],d.D[k][i],wpoly[j]);A=std::move(next);}int bad=0;for(auto &v:A)for(auto &a:v)if(sgn(a)!=sg)bad++;return bad;}
int main(int argc,char**argv){
    int N=533,first=argc>1?atoi(argv[1]):1,last=argc>2?atoi(argv[2]):40;
    assert(1<=first&&first<=last&&last<=40);
    std::ifstream in("bands.txt"); struct Rec{int j,s,l,h,m;}; vector<Rec> all,rs; int M=0;
    Rec r;while(in>>r.j>>r.s>>r.l>>r.h>>r.m)all.push_back(r);
    assert(in.eof()&&all.size()==40);
    for(int i=0;i<40;i++){
        r=all[i];assert(r.j==i+1&&r.s>=-1&&16*N-r.s>0&&0<r.l&&r.l<r.h&&r.m>0);
        int sg=(r.j&1)?-1:1,ml=parity(r.m,-sg),mh=parity(r.m,sg);
        assert((N+1)*r.l<ml*(16*N-r.s)&&(N+1)*r.h<mh*(16*N-r.s));
        if(i){auto p=all[i-1];assert(p.h<r.l&&p.h*(16*N-r.s)<r.l*(16*N-p.s));}
        if(i==39)assert(r.h<718&&r.h*(16*N-507)<718*(16*N-r.s));
        if(first<=r.j&&r.j<=last){rs.push_back(r);M=std::max(M,r.m+1);}
    }
    Data d(N,M);for(auto r:rs){
        int sg=(r.j&1)?-1:1,ml=parity(r.m,-sg),mh=parity(r.m,sg);
        int b1=verify_endpoint(d,r.s,r.l,ml,-sg),b2=verify_endpoint(d,r.s,r.h,mh,sg),b3=verify_band(d,r.s,r.l,r.h,mh,sg);
        cout<<r.j<<" "<<r.s<<" "<<r.l<<" "<<r.h<<" "<<ml<<" "<<mh<<" bad "<<b1<<" "<<b2<<" "<<b3<<std::endl;
        assert(b1==0&&b2==0&&b3==0);
    }
    cout<<"PASS lower bands "<<first<<" through "<<last<<"\n";
}
