// Regression for the protected-cluster adversary. Not a minimax proof.
// g++ -O3 -std=c++17 cluster_loss_check_agent1.cpp -o check && ./check
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using ll=long long;
struct Params {
    int n,T,k,h,d,R,a,L,p,e,q;
    Params(int N,int horizon,int K,int H,int D):n(N),T(horizon),k(K),h(H),d(D),R(T-h),a(2*R-d),L(a+1),p(2*a+1),e(R-d+1),q((n-2*e)/(3*a+1)){}
    bool valid() const {
        return h>=1&&h<T&&d>=1&&d<=R&&k>=1&&q>=h&&
            1LL*(q-h+1)*L>=1LL*k*h+1LL*h*h&&p>k+h;
    }
    ll A() const {return 1LL*L*(p-k-h);}
    ll C() const {return 1LL*p*(L+k+h);}
    int lower() const {return (int)std::max(0LL,(A()*h-C()+A()+C()-1)/(A()+C()));}
};
// status bits: 1=burned; 2=revealed. Protection is a separate array.
static int play(const Params &z,int policy,std::mt19937 &rng) {
    const auto [n,T,k,h,d,R,a,L,p,e,q]=z;
    std::vector<unsigned char> status(n+2,0),prot(n+2,0),final(n+2,0);
    std::vector<unsigned char> occupied(q,0),opened(q,0);
    std::vector<int> cluster(n+2,-1),start(q);
    for(int i=1;i<=e;i++)prot[i]=prot[n+1-i]=1;
    for(int j=0;j<q;j++){
        start[j]=e+1+j*(3*a+1)+a;
        for(int i=start[j];i<start[j]+L;i++)cluster[i]=j;
    }
    int good=0,bad=0,u=0,opens=0,unionSize=0;
    ll sumNominal=0;
    for(int t=1;t<=h;t++){
        for(int i=1;i<=n;i++)if(status[i]&1){
            if(i>1)status[i-1]|=4;
            if(i<n)status[i+1]|=4;
        }
        int burned=0,marked=0,P=0;
        for(int i=1;i<=n;i++){
            if(status[i]&4)status[i]=(status[i]&3)|1;
            burned+=(status[i]&1)!=0;
            marked+=(status[i]&2)!=0;
            P+=prot[i];
        }
        assert(burned<=t*t-1);
        assert(marked==k*(t-1));
        assert(P==2*e+p*good);
        int rem=k;
        for(int i=1;i<=n&&rem;i++)if(prot[i]&&!status[i]){status[i]|=2;rem--;}
        if(rem){
            u=t;
            assert(2LL*e+1LL*p*good<=1LL*k*t+1LL*t*t-2);
            for(int j=0;j<q&&rem;j++)if(!occupied[j]){
                for(int i=start[j];i<start[j]+L&&rem;i++)if(!status[i]){
                    if(!opened[j]){opened[j]=1;opens++;}
                    status[i]|=2;rem--;
                }
            }
        }
        assert(rem==0);
        std::vector<int> avail,goods,bads;
        for(int i=1;i<=n;i++)if(status[i]==2){
            avail.push_back(i);
            if(prot[i])bads.push_back(i);
            else {assert(cluster[i]>=0&&!occupied[cluster[i]]);goods.push_back(i);}
        }
        assert(!avail.empty());
        auto choose=[&](const std::vector<int>&v){return v[rng()%v.size()];};
        int x;
        if(policy==0)x=goods.empty()?choose(avail):choose(goods);
        else if(policy==1)x=bads.empty()?choose(avail):choose(bads);
        else if(policy==2)x=choose(avail);
        else if(policy==3){
            int r=T-t;std::vector<int> sum(n+1,0);
            for(int i=1;i<=n;i++)sum[i]=sum[i-1]+(final[i]==0);
            int best=-1;x=avail[0];
            for(int y:avail){int sc=sum[std::min(n,y+r)]-sum[std::max(0,y-r-1)];
                if(sc>best||(sc==best&&prot[x]&&!prot[y])){best=sc;x=y;}}
        }else x=(!goods.empty()&&rng()%4!=0)?choose(goods):choose(avail);
        assert(status[x]==2);
        int old=unionSize,r=T-t;
        for(int i=std::max(1,x-r);i<=std::min(n,x+r);i++)if(!final[i]){final[i]=1;unionSize++;}
        sumNominal+=2*r+1;
        if(prot[x]){bad++;assert(unionSize-old+d<=2*r+1);}
        else{
            good++;int j=cluster[x];assert(j>=0&&!occupied[j]&&opened[j]);occupied[j]=1;
            for(int i=x-a;i<=x+a;i++){assert(i>e&&i<=n-e&&!prot[i]);prot[i]=1;}
            for(int i=start[j];i<start[j]+L;i++)assert(prot[i]);
        }
        status[x]|=1;
        assert(good+bad==t);
        assert(unionSize+1LL*bad*d<=sumNominal);
    }
    assert(good<=opens);
    assert(1LL*L*opens<=1LL*L*u+1LL*k*u+1LL*u*u);
    assert(z.A()*h<=(z.A()+z.C())*bad+z.C());
    assert(bad>=z.lower());
    assert(unionSize+1LL*(T-h)*(T-h)+1LL*bad*d<=1LL*T*T);
    return bad;
}
int main(){
    std::mt19937 rng(17011);
    int cases=0,plays=0,positive=0;
    for(int T:{80,150,300,600,1000})for(int j:{10,15,20,25,30,35,38,39}){
        int k=j*T/10,delta10=std::min(20,40-j);
        Params z(99*T*T/100,T,k,delta10*T/240,delta10*T/60);
        if(!z.valid())continue;
        cases++;positive+=z.lower()>0;
        int best=z.h;
        for(int policy=0;policy<5;policy++){
            int b=play(z,policy,rng);best=std::min(best,b);plays++;
        }
        std::cout<<"T="<<T<<" k="<<k<<" h="<<z.h<<" d="<<z.d<<" lower="<<z.lower()<<" minObserved="<<best<<"\n";
    }
    for(int T:{100,250,500,1000}){
        Params z(99*T*T/100,T,2*T,3*T/32,3*T/7);
        if(!z.valid())continue;
        cases++;positive+=z.lower()>0;
        int best=z.h;
        for(int policy=0;policy<5;policy++){
            best=std::min(best,play(z,policy,rng));plays++;
        }
        std::cout<<"terminal T="<<T<<" lower="<<z.lower()<<" minObserved="<<best<<"\n";
    }
    std::cout<<cases<<" parameter sets, "<<plays<<" legal plays, "<<positive<<" positive lower bounds PASS\n";
}
