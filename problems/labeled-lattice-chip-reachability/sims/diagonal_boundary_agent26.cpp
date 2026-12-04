// Exact directed-lattice diagonal boundary; C++17, no dependencies.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <vector>
using I=int64_t;
struct Result {I t,delta,peak,peak_time,max_width;};
Result solve(I m){
    assert(m>=1);
    if(m==1)return {0,0,0,0,1};
    I a=0,b=0,t=0,peak=0,tp=0,maxw=1;
    std::vector<I> x(1,m),y;
    I w=std::ceil((std::sqrt(1.0L+8.0L*(m/2))-1)/2);
    while(w>0&&(w-1)*w>=2*(m/2))--w;
    while(w*(w+1)<2*(m/2))++w;
    while(b<m-1){
        I len=b-a+1;y.resize(len+1);
        for(I j=0;j<=len;++j){
            I here=j<len?x[j]:0,prev=j>0?x[j-1]:(a>0?1:0);
            y[j]=(here+1)/2+prev/2;
        }
        ++t;
        if(y[len])++b;else y.pop_back();
        I left=0;
        while(left<(I)y.size()&&y[left]==1)++left;
        a+=left;
        if(b==m-1){assert(left==(I)y.size());}
        else{
            assert(left<(I)y.size());
            x.assign(y.begin()+left,y.end());
            assert((I)x.size()==b-a+1);
            assert(x.front()>=2&&x.back()>0);
            maxw=std::max(maxw,(I)x.size());
            assert((I)x.size()<=w+1);
        }
        I r=2*b-t;
        if(r>peak){peak=r;tp=t;}
        assert(r<=w);
    }
    I delta=2*(m-1)-t;
    assert(delta==peak);
    return {t,delta,peak,tp,maxw};
}
int main(int argc,char**argv){
    for(int k=1;k<argc;++k){
        I m=std::stoll(argv[k]);auto r=solve(m);
        std::cout<<m<<" "<<r.t<<" "<<r.delta<<" "<<r.peak_time<<" "
                 <<r.max_width<<" "<<r.delta/std::sqrt((long double)m)<<"\n"<<std::flush;
    }
}
