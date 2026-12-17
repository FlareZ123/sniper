// Exact bit-packed mod-3 signed-moment mask enumeration.
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;
struct F3 { U a=0,b=0; }; // disjoint bit planes for entries 1 and 2
F3 add(F3 x,F3 y){return {(~(x.a|x.b)&y.a)|(x.a&~(y.a|y.b))|(x.b&y.b),(~(x.a|x.b)&y.b)|(x.b&~(y.a|y.b))|(x.a&y.a)};}
int mod3(int x){x%=3;return x<0?x+3:x;}
int bit(U x){return __builtin_ctzll(x);}
int pop(U x){return __builtin_popcountll(x);}
F3 outer(const std::vector<int>& f,int c){F3 m;for(int i=0;i<(int)f.size();++i)for(int j=0;j<(int)f.size();++j){int k=mod3(mod3(c)*mod3(f[i])*mod3(f[j]));if(k==1)m.a|=U(1)<<(8*i+j);if(k==2)m.b|=U(1)<<(8*i+j);}return m;}
bool rank3(F3 m,int d){
    F3 rows[8];for(int i=0;i<d;++i) rows[i]={(m.a>>(8*i))&255,(m.b>>(8*i))&255};
    int r=0;for(int j=0;j<d;++j){U mask=U(1)<<j;int k=r;while(k<d&&!((rows[k].a|rows[k].b)&mask))++k;if(k==d)continue;
        F3 p=rows[k];rows[k]=rows[r];if(++r==3)return true;
        if(p.b&mask)std::swap(p.a,p.b); // pivot 1
        for(int i=r;i<d;++i){if(rows[i].a&mask)rows[i]=add(rows[i],{p.b,p.a});else if(rows[i].b&mask)rows[i]=add(rows[i],p);}
    }return false;
}
struct Problem {int id,n,d;U all,on0,off0; std::vector<U> imp,rev; std::vector<int> coeff; std::vector<F3> mat; U nonzero=0; U total=0,r3=0,zero=0;};
F3 extend(const Problem& p,F3 m,U bits){while(bits){int j=bit(bits);bits&=bits-1;m=add(m,p.mat[j]);}return m;}
void rec(Problem& p,U on,U off,F3 m){U unk=p.all&~(on|off);if(!unk){if(!(on&p.nonzero)){++p.zero;return;}++p.total;if(rank3(m,p.d)){++p.r3;return;}std::cout<<"R "<<p.id<<' '<<on<<'\n';return;}
    int f=-1,best=-1;for(U u=unk;u;u&=u-1){int j=bit(u),v=pop(p.imp[j]);if(v>best){best=v;f=j;}}
    U on1=on|p.imp[f];if(!(on1&off))rec(p,on1,off,extend(p,m,on1&~on));
    U off1=off|p.rev[f];if(!(on&off1))rec(p,on,off1,m);
}
int main(){std::ios::sync_with_stdio(false);std::cin.tie(nullptr);Problem p;while(std::cin>>p.id>>p.n>>p.d>>p.on0>>p.off0){if(p.n<=0||p.n>=64||p.d<=0||p.d>8)return 2;p.all=(U(1)<<p.n)-1;p.imp.resize(p.n);p.rev.assign(p.n,0);p.coeff.resize(p.n);p.mat.resize(p.n);p.nonzero=p.total=p.r3=p.zero=0;for(int j=0;j<p.n;++j){std::cin>>p.imp[j]>>p.coeff[j];std::vector<int> f(p.d);for(int& x:f)std::cin>>x;p.mat[j]=outer(f,p.coeff[j]);if(p.coeff[j])p.nonzero|=U(1)<<j;for(U u=p.imp[j];u;u&=u-1)p.rev[bit(u)]|=U(1)<<j;}
    if(p.on0&p.off0)return 3;rec(p,p.on0,p.off0,extend(p,{},p.on0));std::cout<<"T "<<p.id<<' '<<p.total<<' '<<p.r3<<' '<<p.zero<<'\n';}}
