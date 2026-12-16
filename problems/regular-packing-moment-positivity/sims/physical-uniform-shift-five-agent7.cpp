// Exact fixed-point Fourier / interpolation certificate for uniform shifted differences.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <unordered_map>
#include <vector>
using I=int64_t;using W=__int128_t;using U=uint64_t;
constexpr I S=I(1)<<48, PERIOD=1768559438007110LL;
constexpr int DEPTH=10, GRID=1<<DEPTH, NF=100;
constexpr I TA=109, TB=250;
I mul(I a,I b){return I(W(a)*b/S);}
I divq(I a,I b){assert(b>0);return I(W(a)*S/b);}
I ceildiv(W a,W b){assert(a>=0&&b>0);return I((a+b-1)/b);}
struct Z{I r,i;};
Z cmul(Z a,Z b){return {mul(a.r,b.r)-mul(a.i,b.i),mul(a.r,b.i)+mul(a.i,b.r)};}
// x is exact fixed point; Taylor recurrence with rounding toward zero.
Z uniform_char(I x){
    if(x<=S){Z sum{S,0},term{S,0};for(int j=1;j<=20;++j){term={-mul(term.i,x)/(j+1),mul(term.r,x)/(j+1)};sum.r+=term.r;sum.i+=term.i;}return sum;}
    I y=x-((x+PERIOD/2)/PERIOD)*PERIOD;
    I y2=mul(y,y),ts=y,tc=S,sn=y,cs=S;
    assert(-4*S<y&&y<4*S);
    for(int j=1;j<=20;++j){ts=-mul(ts,y2)/((2*j)*(2*j+1));tc=-mul(tc,y2)/((2*j-1)*(2*j));sn+=ts;cs+=tc;}
    return {divq(sn,x),divq(S-cs,x)};
}
I gauss_weight(int n){I x=I(W(n)*n*S/12800),term=S,sum=S;for(int j=1;j<=20;++j){term=-mul(term,x)/j;sum+=term;}for(int j=0;j<5;++j)sum=mul(sum,sum);return sum;}
std::array<I,NF+1> weight;I total;
std::array<std::array<Z,NF+1>,GRID+1> G;
void init(){total=0;for(int n=0;n<=NF;++n){weight[n]=gauss_weight(n)*(n?2:1);total+=weight[n];}
    for(int d=0;d<=GRID;++d)for(int n=0;n<=NF;++n){I x=I(n)*d*(S/GRID);Z z=uniform_char(x);G[d][n]={S-z.r*TA/TB,-z.i*TA/TB};}
}
struct Cert {
    int k;I target;std::unordered_map<U,I> cache;
    uint64_t boxes=0,passed=0,visited=0;int finest=0;I least_margin=std::numeric_limits<I>::max();
    I vertex(std::array<int,5> d){std::sort(d.begin(),d.begin()+k);U key=0;for(int j=0;j<k;++j)key=(key<<11)|U(d[j]);auto it=cache.find(key);if(it!=cache.end())return it->second;
        I sum=0;for(int n=0;n<=NF;++n){Z z{S,0};for(int j=0;j<k;++j)z=cmul(z,G[d[j]][n]);sum+=mul(weight[n],z.r);}I ans=divq(sum,total);cache.emplace(key,ans);return ans;
    }
    void visit(const std::array<int,5>& lo,int step,int depth){++boxes;I v=std::numeric_limits<I>::max();std::array<int,5>d;
        // interpolation bound M*k*h^2/8, M=1 or 5/4; h=10 step/GRID.
        I interp=ceildiv(W(S)*k*(k==4?4:5)*100*step*step,W(32)*GRID*GRID);
        I arithmetic=ceildiv(S,100000);
        // If any corner is too small to certify the entire cell, subdivide immediately.
        bool pass=true;
        for(int mask=0;mask<(1<<k);++mask){d=lo;for(int j=0;j<k;++j)if(mask>>j&1)d[j]+=step;
            I val=vertex(d);v=std::min(v,val);if(v-arithmetic-interp<target){pass=false;break;}}
        if(pass){++passed;finest=std::max(finest,depth);least_margin=std::min(least_margin,v-arithmetic-interp-target);return;}
        if(step==1){std::cerr<<"UNCERTIFIED k="<<k<<" lo=";for(int j=0;j<k;++j)std::cerr<<lo[j]<<",";std::cerr<<" value="<<double(v)/S<<" target="<<double(target)/S<<"\n";std::exit(1);}
        int half=step/2;
        for(int mask=0;mask<(1<<k);++mask){d=lo;for(int j=0;j<k;++j)if(mask>>j&1)d[j]+=half;
            if(!std::is_sorted(d.begin(),d.begin()+k))continue;
            visit(d,half,depth+1);
        }
        if(boxes/1000000>visited){visited=boxes/1000000;std::cout<<"progress "<<k<<" boxes "<<boxes<<" vertices "<<cache.size()<<"\n"<<std::flush;}
    }
    void run(int K,int size,I tgt){k=K;target=tgt;cache.reserve(100000);visit({},size,0);std::cout<<"PASS k="<<k<<" boxes="<<boxes<<" leaves="<<passed<<" vertices="<<cache.size()<<" depth="<<finest<<" margin_fp="<<least_margin<<"\n"<<std::flush;}
};
int main(){init();std::cout<<"weight total fp "<<total<<"\n"<<std::flush;{Cert c;c.run(4,GRID/2,ceildiv(S,25));}{Cert c;c.run(5,GRID,ceildiv(S,1000));}}
