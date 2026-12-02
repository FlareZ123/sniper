// Exact diagnostic for threshold-graph path matroids. C++17, no dependencies.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
using ll=long long;
struct Threshold {
    vector<int> h; int q;
    int n() const {return int(h.size())+q;}
    int p() const {return int(h.size());}
    vector<int> greedy() const {
        vector<int> g;
        for(int i=0;i<p();i++) if(h[i]>int(g.size()))g.push_back(i);
        return g;
    }
    bool trace(const vector<int>& S) const {
        int a=0;while(a<int(S.size())&&S[a]<p())a++;
        int b=int(S.size())-a;
        if(a>b+1)return false;
        for(int j=0;j<min(a,b);j++)
            if(S[a+b-1-j]-p()<q-h[S[j]])return false;
        return true;
    }
    int longest()const {
        auto g=greedy();int m=g.size();
        return q+m+(m==q && (m==0 ? p()>0 : g.back()+1<p()));
    }
    vector<int> spectrum()const {
        auto g=greedy(); vector<int> s(n()+1,0); int L=longest();
        for(int t=1;t<=L;t++)s[t]=1;
        for(int j=1;j<=int(g.size());j++){
            int H=h[g[j-1]];Threshold cap{{},q-H+j-1};
            for(int x:h)cap.h.push_back(min(x,j-1)+max(0,x-H));
            int Lj=cap.longest();
            for(int t=2*j;t<=Lj;t++)s[t]=-1;
        }
        return s;
    }
    vector<int> canonical(int j,int c,int t)const {
        vector<int>S;
        for(int i=j-c;i<j;i++)S.push_back(i);
        for(int i=n()-t+c;i<n();i++)S.push_back(i);
        return S;
    }
    int shifted_status(int t)const {
        if(!trace(canonical(0,0,t)))return 0;
        vector<int> C;int prev=0;
        for(int j=1;j<=n();j++){
            int lo=max(0,t-(n()-j)),hi=min(j,t);
            while(lo<hi){int m=(lo+hi+1)/2;
                if(trace(canonical(j,m,t)))lo=m;else hi=m-1;}
            assert(lo==prev||lo==prev+1);
            if(lo>prev)C.push_back(j-1);prev=lo;
        }
        assert(int(C.size())==t);
        return trace(C)?1:-1;
    }
    vector<Mask> graph()const {
        vector<Mask>A(n());
        for(int i=0;i<n();i++)for(int j=i+1;j<n();j++){
            bool edge=i>=p()||(j>=p()&&j-p()>=q-h[i]);
            if(edge){A[i]|=Mask(1)<<j;A[j]|=Mask(1)<<i;}
        }
        return A;
    }
};
Threshold from_word(int n,Mask w){Threshold g{{},0};
    for(int i=n-1;i>=0;i--){if(i&&(w>>(i-1)&1))g.q++;else g.h.push_back(g.q);}
    return g;
}
vector<int> full_brute(Threshold const&g,ll& subsets,ll& exchanges){
    int n=g.n(),lim=1<<n;auto A=g.graph();vector<Mask>end(lim);
    vector<vector<Mask>> B(n+1);vector<char> has(lim);
    for(int i=0;i<n;i++)end[1<<i]=1<<i;
    for(Mask m=1;m<Mask(lim);m++){
        vector<int>S;for(int i=0;i<n;i++)if(m>>i&1)S.push_back(i);
        assert(g.trace(S)==bool(end[m]));subsets++;
        if(!end[m])continue;
        has[m]=1;B[S.size()].push_back(m);
        for(Mask e=end[m];e;e&=e-1){int v=__builtin_ctz(e);
            for(Mask a=A[v]&~m;a;a&=a-1){Mask b=a&-a;end[m|b]|=b;}}
    }
    vector<int>s(n+1);
    for(int t=2;t<=n;t++){
        if(B[t].empty())continue;
        s[t]=1;vector<char>sup(lim);
        for(Mask b:B[t])sup[b]=1;
        for(int i=0;i<n;i++)for(Mask m=0;m<Mask(lim);m++)if(m>>i&1)sup[m]|=sup[m^(1u<<i)];
        for(Mask a:B[t]){for(Mask x=a;x;x&=x-1){
            Mask a0=a^(x&-x),bad=0;exchanges++;
            for(Mask y=(lim-1)^a;y;y&=y-1)if(!has[a0|(y&-y)])bad|=y&-y;
            if(sup[a0|bad]){s[t]=-1;break;}
        }if(s[t]<0)break;}
    }
    return s;
}
int main(){
    ll graphs=0,alltests=0,brutegraphs=0,brutetests=0,subsets=0,exchanges=0;
    for(int n=1;n<=16;n++)for(Mask w=0;w<(1u<<(n-1));w++){
        auto g=from_word(n,w);auto s=g.spectrum();graphs++;
        for(int t=2;t<=n;t++){
            assert(s[t]==g.shifted_status(t));alltests++;
            if(s[t]==1)for(int u=t+1;u<=n;u++)if(u%2==t%2||t%2==0)assert(s[u]!=-1);
        }
        if(n<=10){auto b=full_brute(g,subsets,exchanges);brutegraphs++;
            for(int t=2;t<=n;t++){assert(s[t]==b[t]);brutetests++;}}
    }
    for(int l=2;l<=100;l++){
        Threshold g{vector<int>(l,l),l+1};g.h.push_back(l+1);auto s=g.spectrum();
        for(int t=3;t<=2*l+2;t++)assert(s[t]==(t%2||t==2*l+2?1:-1));
    }
    cout<<"threshold words "<<graphs<<", shifted-status comparisons "<<alltests<<"\n";
    cout<<"independent subset-DP graphs "<<brutegraphs<<", rank comparisons "<<brutetests<<", subset checks "<<subsets<<", exchange queries "<<exchanges<<"\n";
    cout<<"alternation family 99 parameters; PASS\n";
}
