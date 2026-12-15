// Exact small-order support enumeration and constructive upper labels for B(d,q).
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <algorithm>
using U=uint64_t;
int N,best; U full,adj[63]; std::vector<int> chosen; uint64_t tested;
int q,d;
int mul(int a,int b){
    if(q!=4)return a*b%q;
    int z=0; for(int j=0;j<2;j++){if((b>>j)&1)z^=a<<j;}
    if(z&8)z^=11; // degree at most two here; defensive
    if(z&4)z^=7; // x^2+x+1
    return z;
}
int add(int a,int b){return q==4?a^b:(a+b)%q;}
std::vector<std::vector<int>> points(){
    int total=1;for(int i=0;i<d;i++)total*=q;
    std::vector<std::vector<int>> P;
    for(int x=1;x<total;x++){
        int y=x;std::vector<int> a(d);for(int i=0;i<d;i++){a[i]=y%q;y/=q;}
        int j=0;while(!a[j])j++;if(a[j]==1)P.push_back(a);
    }
    return P;
}
int pairing(const std::vector<int>&a,const std::vector<int>&b){int z=0;for(int i=0;i<d;i++)z=add(z,mul(a[i],b[i]));return z;}
int expected(){
    if(d==1)return 3;if(d==2)return 6;
    if(d==3&&q==2)return 9;if(d==3&&q==3)return 11;
    if(d==4&&q==2)return 12;if(d==5&&q==2)return 18;return 4*d;
}
void visit(int start,U S,U covered,U multi){
    ++tested;int s=chosen.size();U outside=full&~S;
    if(!(outside&~covered)){
        int w=2*s;U unique=outside&covered&~multi;
        for(int v:chosen)if(adj[v]&unique)++w;
        best=std::min(best,w);
    }
    if(2*(s+1)>=best)return;
    for(int v=start;v<N;v++){
        chosen.push_back(v);visit(v+1,S|(U(1)<<v),covered|adj[v],multi|(covered&adj[v]));chosen.pop_back();
    }
}
int main(){
    for(auto [di,qi]:std::vector<std::pair<int,int>>{{1,2},{2,2},{2,3},{2,4},{2,5},{3,2},{3,3},{3,4},{3,5},{4,2},{5,2}}){
        d=di;q=qi;auto P=points();int M=P.size();N=2*M;assert(N<=63);full=(U(1)<<N)-1;
        for(int i=0;i<N;i++)adj[i]=0;
        int deg=1;for(int i=1;i<d;i++)deg*=q;
        for(int i=0;i<M;i++)for(int j=0;j<M;j++)if(pairing(P[i],P[j])){adj[i]|=U(1)<<(M+j);adj[M+j]|=U(1)<<i;}
        for(int i=0;i<N;i++)assert(__builtin_popcountll(adj[i])==deg);
        int kL=0,kR=0;
        if(d==1){kL=0;kR=1;}
        else if(d==2){kL=kR=1;}
        else if(d==3&&(q==2||q==3)){kL=1;kR=2;}
        else if((d==4||d==5)&&q==2){kL=kR=2;}
        int h=d-kL-kR;
        // K_L spans first kR axes, K_R spans last kL axes. Both W's consist
        // of radical plus the shared h middle axes; select every radical
        // point and a coordinate quotient basis. Compute optimal labels for S.
        U S=0;for(int side=0;side<2;side++)for(int i=0;i<M;i++){
            auto &a=P[i];int nonzero=0;bool radical=true;
            for(int j=0;j<d;j++)if(a[j]){nonzero++;if(side==0?j>=kR:j<kR+h)radical=false;}
            bool middle=false;if(nonzero==1)for(int j=kR;j<kR+h;j++)if(a[j])middle=true;
            if(radical||middle)S|=U(1)<<(i+side*M);
        }
        U cov=0,multi=0;int w=0;
        for(int v=0;v<N;v++)if(S>>v&1){w+=2;multi|=cov&adj[v];cov|=adj[v];}
        assert(!(full&~S&~cov));U unique=full&~S&cov&~multi;
        for(int v=0;v<N;v++)if((S>>v&1)&&(adj[v]&unique))++w;
        assert(w==expected());best=w;tested=0;
        if(d<5)visit(0,0,0,0); // d=5 has analytic lower bound; only upper tested
        assert(best==expected());
        std::printf("PASS d=%d q=%d n=%d deg=%d weight=%d %s supports=%llu\n",d,q,N,deg,best,d<5?"exact":"explicit upper",(unsigned long long)tested);
    }
}
