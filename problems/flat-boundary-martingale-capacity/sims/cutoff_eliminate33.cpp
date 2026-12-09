#include <gmpxx.h>
#include <iostream>
#include <fstream>
#include <map>
#include <vector>
#include <stdexcept>
using namespace std;
using Z=mpz_class;
struct K {
 Z a,b,c,d;
 K():a(0),b(0),c(0),d(1){}
 K(Z A,Z B,Z C,Z D):a(A),b(B),c(C),d(D){norm();}
 void norm(){if(d==0)throw runtime_error("zero denominator");if(d<0){a=-a;b=-b;c=-c;d=-d;}Z g;mpz_gcd(g.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),c.get_mpz_t());mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),d.get_mpz_t());if(g!=1){mpz_divexact(a.get_mpz_t(),a.get_mpz_t(),g.get_mpz_t());mpz_divexact(b.get_mpz_t(),b.get_mpz_t(),g.get_mpz_t());mpz_divexact(c.get_mpz_t(),c.get_mpz_t(),g.get_mpz_t());mpz_divexact(d.get_mpz_t(),d.get_mpz_t(),g.get_mpz_t());}}
 bool zero()const{return a==0&&b==0&&c==0;}
 K operator-()const{K x=*this;x.a=-a;x.b=-b;x.c=-c;return x;}
 K operator+(const K&v)const{if(zero())return v;if(v.zero())return *this;if(d==v.d)return K(a+v.a,b+v.b,c+v.c,d);return K(a*v.d+v.a*d,b*v.d+v.b*d,c*v.d+v.c*d,d*v.d);}
 K operator-(const K&v)const{return *this+(-v);}
 K operator*(const K&v)const{if(zero()||v.zero())return K();if(b==0&&c==0)return K(a*v.a,a*v.b,a*v.c,d*v.d);if(v.b==0&&v.c==0)return K(v.a*a,v.a*b,v.a*c,v.d*d);Z cross=b*v.c+c*v.b,top=c*v.c;return K(16*a*v.a-4*cross-30*top,16*(a*v.b+b*v.a)-120*cross-904*top,16*(a*v.c+b*v.b+c*v.a)+120*cross+780*top,16*d*v.d);}
 K inv()const{if(zero())throw runtime_error("inverse zero");if(b==0&&c==0)return K(d,0,0,a);Z m00=16*a,m10=16*b,m20=16*c,m01=-4*c,m11=16*a-120*c,m21=16*b+120*c,m02=-4*b-30*c,m12=-120*b-904*c,m22=16*a+120*b+780*c;Z x=m11*m22-m12*m21,y=m12*m20-m10*m22,z=m10*m21-m11*m20;Z det=m00*x+m01*y+m02*z;return K(16*d*x,16*d*y,16*d*z,det);}
};
K read(istream&f){Z a,b,c,d;f>>a>>b>>c>>d;return K(a,b,c,d);}
void put(map<int,K>&r,int i,const K&v){if(v.zero())return;auto it=r.find(i);if(it==r.end()){r.emplace(i,v);return;}K z=it->second+v;if(z.zero())r.erase(it);else it->second=move(z);}
int main(int argc,char**argv){if(argc!=3)return 1;ifstream f(argv[1]);int n,m;f>>n>>m;vector<map<int,K>>p(n);vector<K>b(n);vector<bool>used(n,false);int rank=0;
 for(int rid=0;rid<m;++rid){int s;f>>s;map<int,K>r;for(int z=0;z<s;++z){int i;f>>i;r.emplace(i,read(f));}K rhs=read(f);bool newp=false;while(!r.empty()){auto it=r.begin();int j=it->first;K v=it->second;r.erase(it);if(!used[j]){K inv=v.inv();for(auto&[k,w]:r)w=w*inv;p[j]=move(r);b[j]=rhs*inv;used[j]=true;++rank;newp=true;break;}rhs=rhs-v*b[j];for(auto&[k,w]:p[j])put(r,k,-(v*w));}if(!newp&&!rhs.zero()){cerr<<"INCONSISTENT "<<rid<<" rank "<<rank<<"\n";return 2;}if(rid%100==0)cerr<<rid<<" rank "<<rank<<"\n";}
 cerr<<"FINAL rank "<<rank<<" of "<<n<<"\n";if(rank!=n)return 3;vector<K>x(n);for(int j=n-1;j>=0;--j){K z=b[j];for(auto&[k,w]:p[j])z=z-w*x[k];x[j]=move(z);}ofstream out(argv[2]);for(const auto&v:x)out<<v.a<<' '<<v.b<<' '<<v.c<<' '<<v.d<<'\n';return 0;}
