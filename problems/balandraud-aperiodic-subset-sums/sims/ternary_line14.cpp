// Exact finite structural reduction for odd mixed BGGH, M<10000.
// g++ -O3 -std=c++17 ternary_line14.cpp -o /tmp/ternary_line14
// /tmp/ternary_line14
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <array>
#include <set>
#include <tuple>
using namespace std;
using I=int64_t; using U=uint32_t;
I F(I m){return 1+(m+1)*(m+1)/4;}
I Q(I c,I b){assert(c>=0&&b>0);I t=c/b,r=c%b;return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1);}
I rt(I n){assert(n>=0);I lo=0,hi=n+1;while(hi-lo>1){I mid=(lo+hi)/2;if(mid<=n/mid)lo=mid;else hi=mid;}return lo;}
bool pure3(I M){while(M%3==0)M/=3;return M==1;}
I cap(I M,I h,I m){I q=M/h;return rt(4*min(h-1,(F(m)-1)/q)-1)-1;}
int q,m; U all; I visited,eligible,fail;
U sh(U b,int t){t%=q;return ((b<<t)|(b>>(q-t)))&all;}
void walk(int x,int c,int d,U a,U b,U f){
    if(c>m||c+2*(q-x)<m||d+(q-x)<2)return;
    if(x==q){
        if(c!=m||d<2)return;
        ++visited;
        if(a!=all)return;
        ++eligible;
        if(f!=all&&q+__builtin_popcount(b)+__builtin_popcount(f)<F(m))++fail;
        return;
    }
    walk(x+1,c,d,a,b,f);
    walk(x+1,c+1,d,a|sh(a,x),b|sh(b,x),f|sh(f,x));
    walk(x+1,c+2,d+1,a|sh(a,x)|sh(a,2*x),b|sh(b,2*x)|sh(a,x),f|sh(f,2*x)|sh(b,x));
}
int main(){
    I orders=0;array<I,3> rows{};set<pair<int,int>> residual;
    for(I M=15;M<10000;M+=6){
        if(pure3(M))continue;
        ++orders;
        for(I h=3;h<M;h+=3){if(M%h)continue; I idx=M/h;
            for(I n=2;F(n-1)<M;++n){if(2*F(n)<=M+1)continue;
                for(I a=0;a<=cap(M,h,n);++a){I c=n-a,B=F(a);
                    array<bool,3> possible={a>=1,h!=3||(a==0&&c>=3),h!=3||(a==0&&c>=4)};
                    array<I,3> z={Q(c,h)-2,Q(max(I(0),c-2),h),Q(max(I(0),c-4),2*h/3)};
                    for(int j=0;j<3;++j)if(possible[j]){
                        ++rows[j]; I zz=max(I(1),z[j]);
                        if(zz>=idx||idx*B+(h-B)*zz>=F(n))continue;
                        assert(j==2&&h==3&&a==0&&idx<=17);
                        residual.emplace(idx,n);
                    }
                }
            }
        }
    }
    cout<<"orders "<<orders<<" occupied "<<rows[0]<<" triple "<<rows[1]<<" two-double "<<rows[2]<<" residual "<<residual.size()<<"\n";
    I total=0; for(auto [Q0,M0]:residual){q=Q0;m=M0;all=(U(1)<<q)-1;visited=eligible=fail=0;walk(1,0,0,1,0,0);cout<<q<<" "<<m<<" "<<visited<<" "<<eligible<<" "<<fail<<"\n";assert(!fail);total+=eligible;}
    cout<<"eligible profile total "<<total<<"\n";
}
