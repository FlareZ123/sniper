#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;
constexpr int M=40;
using Hist=array<I,M>;
struct Step {I k;bool stable5,stable6;};
Step hh(Hist H,int D){
    I steps=0; bool st5=true,st6=true;
    for(int d=D;d>=2;--d){
        I q=H[d]/(d+1), r=H[d]%(d+1);
        H[d]=r; H[d-1]+=q*d;steps+=q;
        if(!r)continue;
        if(d==2)return {steps+1,st5,st6};
        I need=d+1-r; Hist take{};
        for(int j=d-1;j>=2 && need;--j){
            take[j]=min(H[j],need);need-=take[j];
            if(take[j]){
                if(d>=6 && j<5)st5=false;
                if(d>6 && j<6)st6=false;
                if(d<=5 && j!=d-1)st5=false;
            }
        }
        if(need)return {steps+1,false,false};
        for(int j=d-1;j>=2;--j){H[j]-=take[j];H[j-1]+=take[j];}
        H[d]=0;H[d-1]+=r-1;++steps;
    }
    return {steps+1,st5,st6};
}
// a-21h, rows h odd/even; columns s mod6; parity q=0/1.
constexpr int OFF[2][6][2]={
    {{-3,10},{16,3},{-7,6},{12,-1},{-3,6},{12,3}},
    {{0,-1},{5,6},{4,3},{9,10},{4,-1},{5,10}}
};
struct Cost{int d,side;I cost;};
struct Census{
    int H,p,alpha,B,D,q; I unit; vector<int> residues; vector<Cost> costs; Hist V{},T{};
    I patterns=0,eligible=0,evals=0,stable=0;int maxH=0;
    bool counter=false;
    Census(int H_,int p_,int a_):H(H_),p(p_),alpha(a_),B(a_+7-6*p_),D(max(6,B+12)),q((p_+H_+a_+100)%2){
        for(int r=p;r<6;r+=2)if(alpha<OFF[H-1][r][q])residues.push_back(r);
        unit=1;for(int d=2;d<=D+1;d++)unit=lcm(unit,I(d));
        for(int d=2;d<=D;d++)if(d!=5&&d!=6){I c=I(d-5)*(d-6)*(unit/(d+1));if(c<=B*unit)costs.push_back({d,0,c});}
        for(int d=3;d<=5;d++){I c=I(7)*(d-1)*(d-2)*(unit/(d+1));if(c<=B*unit)costs.push_back({d,1,c});}
        sort(costs.begin(),costs.end(),[](auto a,auto b){return a.cost>b.cost;});
    }
    void leaf(int b){
        ++patterns; I U=alpha+p+b,A=0,tail=2+p+b;int low=5,high=2;
        for(int d=2;d<=D;d++){
            U-=(d-5)*V[d];A+=V[d];
            if(d<5&&V[d])low=min(low,d);
            if(d>=3&&T[d]){high=max(high,d);tail+=(d-1)*T[d];}
        }
        if(low<high)return;
        ++eligible;
        for(int h=H;h<=31;h+=2){
            I u=21*h+U;if(u<0)continue;
            bool allStable6=true;
            for(int r:residues){
                // least s >= 21h+1000 with residue r
                I s=21*h+1000; s+=(r-s%6+6)%6;
                Hist hist{};for(int d=2;d<=D;d++)hist[d]=V[d]+T[d];
                hist[6]+=u; hist[5]+=s-u-A;hist[2]+=s-tail;
                assert(hist[5]>=0&&hist[2]>=0);
                hist[1]=2;for(int d=3;d<=D;d++)hist[1]+=(d-2)*hist[d];
                assert(accumulate(hist.begin(),hist.end(),I(0))==5*s+21*h+alpha);
                auto z=hh(hist,D);++evals;
                assert(z.stable5);
                if(z.k>=s+h){
                    cerr<<"COUNTER H="<<H<<" p="<<p<<" alpha="<<alpha<<" h="<<h<<" r="<<r<<" k-s="<<z.k-s<<" b="<<b<<" u="<<u<<" V,T:";
                    for(int d=2;d<=D;d++)if(V[d]||T[d])cerr<<" "<<d<<":"<<V[d]<<","<<T[d];
                    cerr<<"\n";
                    counter=true;return;
                }
                allStable6 &= z.stable6;
            }
            maxH=max(maxH,h);
            if(allStable6){++stable;return;}
        }
        assert(false && "h transfer did not stabilize");
    }
    void rec(size_t i,I budget,int b){
        if(counter)return;
        if(i==costs.size()){leaf(b);return;}
        auto x=costs[i]; auto &arr=x.side?T:V;
        for(I c=0;c<=budget/x.cost;c++){arr[x.d]=c;rec(i+1,budget-c*x.cost,b);if(counter)break;}
        arr[x.d]=0;
    }
    void run(){
        if(residues.empty())return;
        for(int b=0;b<=B/6;b++)rec(0,(B-6*b)*unit,b);
        cout<<H<<" "<<p<<" "<<alpha<<" "<<patterns<<" "<<eligible<<" "<<evals<<" "<<stable<<" "<<maxH<<"\n";
        assert(!counter);
    }
};
I literal(Hist h){
    vector<int> d;for(int i=M-1;i>=1;--i)for(I j=0;j<h[i];++j)d.push_back(i);
    for(I k=1;;++k){
        int x=d.front();d.erase(d.begin());assert(x<=int(d.size()));
        for(int i=0;i<x;i++)if(--d[i]==0)return k;
        sort(d.begin(),d.end(),greater<int>());
    }
}
int main(){
    I total=0,evals=0;int mh=0;
    for(int H=1;H<=2;H++)for(int p=0;p<=1;p++)for(int a=-7+6*p;a<=16;a++){
        Census c(H,p,a);c.run();total+=c.patterns;evals+=c.evals;mh=max(mh,c.maxH);
    }
    cout<<"TOTAL "<<total<<" evals "<<evals<<" maxH "<<mh<<"\n";
    assert(total==2891886&&evals==4222661&&mh==7);
    // all witness base residues, both h parities; thereafter h+2 and s+42 transfer.
    for(int H=1;H<=2;H++)for(int r=0;r<6;r++)for(int q=0;q<2;q++){
        I s=21*H+1000;s+=(r-s%6+6)%6;int p=r%2;
        I a=21*H+OFF[H-1][r][q],u=a+p;
        Hist h{};h[6]=u;h[5]=s-u;h[2]=s-2-p;h[1]=2+4*u+3*(s-u);
        assert((5*s+a)%2==q);auto z=hh(h,6);assert(z.stable5&&z.stable6&&z.k==s+H);assert(literal(h)==z.k);
    }
    cout<<"24 witness bases PASS\n";
}
