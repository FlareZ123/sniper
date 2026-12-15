// Agent 146: cap-two length-67 six-rigid energy exclusion, adapted from A51's exact layer histogram checker.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <functional>
#include <iostream>
#include <numeric>
#include <utility>
#include <vector>
using namespace std;
using Counts=array<int,9>;
using Bits=bitset<256>;
struct Profile { Counts n; int energy; };
int Q[52][52];
int energy(const Counts& n){int e=0;for(int s=1;s<=8;++s)e+=n[s]*s*(s-1)/2;return e;}
vector<int> gains(const Counts& n,const vector<int>& z={}){
    vector<int> g;
    for(int s=1;s<=8;++s)for(int j=0;j<n[s];++j)
        for(int w=s-1;w>0;w-=2)g.push_back(w);
    for(int s:z)for(int w=s;w>0;w-=2)g.push_back(w);
    sort(g.rbegin(),g.rend());return g;
}
int top(const vector<int>& g,int k){
    return accumulate(g.begin(),g.begin()+min(k,(int)g.size()),0);
}
bool cert(const Counts& n,const vector<int>& z){
    vector<pair<int,int>> classes;
    for(int s=8;s>=1;--s)if(n[s])classes.push_back({s,n[s]});
    vector<vector<int>> suffix(classes.size()+1);
    for(int i=(int)classes.size()-1;i>=0;--i){
        auto [s,c]=classes[i];suffix[i]=suffix[i+1];
        for(int j=0;j<c;++j)for(int w=s-1;w>0;w-=2)suffix[i].push_back(w);
        sort(suffix[i].rbegin(),suffix[i].rend());
    }
    function<bool(int,int,int,int,Bits)>go=[&](int i,int t,int x,int e,Bits mask){
        if(t>17)return false;
        if(x>=33&&e>=16)for(int a=17;a<=x-16;++a)if(mask[a])return true;
        if(i==(int)classes.size()||t==17)return false;
        if(x+top(suffix[i],17-t)<33)return false;
        auto [s,c]=classes[i];
        if(go(i+1,t,x,e,mask))return true;
        for(int r=1;r<=max(1,s/2);++r){
            int w=r*(s-r);Bits m=mask;
            for(int q=1;q<=min(c,(17-t)/r);++q){
                m|=m<<w;
                if(go(i+1,t+q*r,x+q*w,min(16,e+Q[c][q]),m))return true;
            }
        }
        return false;
    };
    function<bool(int,int,int,Bits)> zero=[&](int i,int t,int x,Bits m){
        if(t>17)return false;
        if(i==(int)z.size())return go(0,t,x,0,m);
        if(zero(i+1,t,x,m))return true;
        int s=z[i];
        for(int r=1;r<=(s+1)/2;++r){
            int w=r*(s+1-r);
            if(zero(i+1,t+r,x+w,m|(m<<w)))return true;
        }
        return false;
    };
    return zero(0,0,0,Bits(1));
}
int main(){
    for(int n=0;n<=34;++n){
        int a=(n+1)/2,b=n/2;
        for(int i=0;i<=a;++i)for(int j=0;j<=b;++j)
            Q[n][i+j]=max(Q[n][i+j],min(16,i*(a-i)+j*(b-j)));
    }
    vector<Profile> profiles;Counts n{};
    function<void(int,int,int)> gen=[&](int s,int left,int layers){
        if(top(gains(n),6)>16)return;
        if(s==0){if(left==0)profiles.push_back({n,energy(n)});return;}
        for(int q=0;q<=min(left/s,34-layers);++q){n[s]=q;gen(s-1,left-s*q,layers+q);}
        n[s]=0;
    };
    gen(8,67,0);
    sort(profiles.begin(),profiles.end(),[](const Profile&a,const Profile&b){return a.energy>b.energy;});
    array<int,17> best;best.fill(-1);
    long long tested=0;
    for(const auto& p:profiles)for(int a=0;a<=8;++a)for(int b=0;b<=a;++b){
        int t=a+b;if(t>16||p.energy<=best[t])continue;
        Counts v=p.n;vector<int> z;bool ok=true;
        for(int s:{a,b})if(s){z.push_back(s);if(--v[s]<0)ok=false;}
        if(!ok||top(gains(v,z),6)>16)continue;
        ++tested;
        if(!cert(v,z))best[t]=p.energy;
    }
    const array<int,17> expect={63,62,62,61,60,58,55,53,52,45,-1,-1,-1,-1,-1,-1,-1};
    cout<<"profiles="<<profiles.size()<<" tested="<<tested<<"\nmax energy:";
    for(int e:best)cout<<" "<<e;
    cout<<endl;
    if(profiles.size()!=1305||best!=expect)return 1;
    array<int,68> dp;dp.fill(-1);dp[0]=0;
    for(int d=0;d<18;++d){
        array<int,68> next;next.fill(-1);
        for(int t=0;t<=67;++t)if(dp[t]>=0)
            for(int z=0;z<=16&&t+z<=67;++z)if(best[z]>=0)
                next[t+z]=max(next[t+z],dp[t]+best[z]);
        dp=next;
    }
    cout<<"total="<<dp[67]<<" minimum required="<<(34*33+33*32)/2<<endl;
    return dp[67]==1085 && dp[67]<(34*33+33*32)/2?0:2;
}
