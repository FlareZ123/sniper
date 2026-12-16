// Exact independent diagnostics for the interval-saturated theorem and
// second odd plateau. Compile g++ -std=c++17 -O3, run modes 1..4.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <queue>
#include <random>
#include <set>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint64_t;
using Edge=pair<int,int>;
int threshold(int n,const vector<Edge>& E){
    Mask full=(Mask(1)<<n)-1;
    int best=n*n+1;
    for(int s=0;s<n;s++){
        Mask S=Mask(1)<<s; int idle=0;
        for(int R=0;R<best;R++){
            Mask before=S,old;
            do{old=S;for(auto[p,q]:E)if((S>>q)&1) S|=Mask(1)<<p;}while(S!=old);
            if(S==full){best=R;break;}
            if(S==before){if(++idle>=n)break;}else idle=0;
            S=(S>>1)|((S&1)<<(n-1));
        }
    }
    return best>n*n?-1:best+n-1;
}
int weightedDiameter(int n,const vector<int>& W){
    vector<int>D(n,n*n+1);D[0]=0;
    using P=pair<int,int>;priority_queue<P,vector<P>,greater<P>>q;q.push({0,0});
    while(!q.empty()){
        auto[d,x]=q.top();q.pop();if(d!=D[x])continue;
        for(int w:W){int y=(x+w)%n;if(d+w<D[y]){D[y]=d+w;q.push({D[y],y});}}
    }
    return *max_element(D.begin(),D.end());
}
vector<Edge> interval(int B,const vector<int>& W){
    vector<Edge>E;for(int w:W)for(int p=w;p<=B;p++)E.push_back({p,p-w});return E;
}
int step(int n,Edge x){return (x.second-x.first+n)%n;}
int T(int n){int k=n/2;return 2*k*(k-1);}
bool extremal(int n,const vector<Edge>& E){
    int k=n/2,m=E.size(),c=k-1;
    if(n%3==0||m<k+3||m>k+5)return false;
    // The unique +1 case is the full interval B=n-2. At the
    // two following sizes every extremizer lies in a full cut B=n-1.
    int B=m==k+3?n-2:n-1;
    for(int p0=0;p0<n;p0++){
        bool ok=true;int a=0,b=0;
        for(auto z:E){int d=step(n,z),w=n-d,s=(z.first-p0+n)%n;
            if((w!=c&&w!=2*c)||s<w||s>B){ok=false;break;}
            if(w==c)++a;else ++b;
        }
        if(ok && a>=k+1 && b>=2)return true;
    }
    return false;
}
void check(int n,const vector<Edge>& E,uint64_t &cases,uint64_t &eq,uint64_t &sync){
    int k=n/2,m=E.size(),g=n;
    for(auto z:E)g=gcd(g,step(n,z));
    int t=threshold(n,E);++cases;assert((t>=0)==(g==1));if(t<0)return;++sync;
    int M=T(n)+(m==k+3);
    bool equality=t==M;
    if(t>M || equality!=extremal(n,E) || ((n%3==0||m>=k+6)&&t>=T(n))){
        cerr<<"FAIL n="<<n<<" m="<<m<<" t="<<t<<" E=";for(auto[p,q]:E)cerr<<p<<":"<<q<<" ";cerr<<endl;abort();
    }
    if(equality)++eq;
}
void intervalCensus(){
    uint64_t cases=0;
    for(int n=3;n<=12;n++)for(Mask s=1;s<(Mask(1)<<(n-1));s++){
        vector<int>W;int g=n;
        for(int w=1;w<n;w++)if(s>>(w-1)&1){W.push_back(w);g=gcd(g,w);}
        if(g!=1)continue;
        int D=weightedDiameter(n,W);
        for(int B=W.back();B<n;B++){
            auto E=interval(B,W);assert(threshold(n,E)==D+n-1-B);++cases;
        }
    }
    cout<<"interval weighted diameter exact cases="<<cases<<endl;
}
void pairCensus(){
    uint64_t cases=0;
    for(int n=17;n<=101;n+=2){int k=n/2;
        for(int d=1;d<n;d++)for(int e=d+1;e<n;e++)if(gcd(n,gcd(d,e))==1){
            vector<bool>S(n);S[0]=true;int dia=0;
            while(count(S.begin(),S.end(),true)<n){auto U=S;for(int x=0;x<n;x++)if(S[x]){U[(x+d)%n]=true;U[(x+e)%n]=true;}S=U;++dia;}
            bool exceptional=d+e==n||(2*d)%n==e||(2*e)%n==d;
            assert(dia<=k-2||exceptional);++cases;
        }
    }
    cout<<"odd additive diameter pair cases="<<cases<<endl;
}
void nearRare(int n){
    int k=n/2,c=k-1;uint64_t cases=0,eq=0,sync=0;
    for(vector<int>H:vector<vector<int>>{{0,1},{0,2},{0,1,2}})
        for(int m=k+3;m<=k+6;m++){
            vector<Edge>E;for(int p:H)E.push_back({p,(p+3)%n});
            auto dfs=[&](auto&&self,int s,int l)->void{if(!l){check(n,E,cases,eq,sync);return;}for(int p=s;p<=n-l;p++){E.push_back({p,(p+k+2)%n});self(self,p+1,l-1);E.pop_back();}};
            dfs(dfs,0,m-int(H.size()));
        }
    cout<<"near-rare n="<<n<<" cases="<<cases<<" sync="<<sync<<" equality="<<eq<<endl;
}
void randomChecks(){
    mt19937 rng(9704);uint64_t cases=0,eq=0,sync=0;
    for(int n=17;n<=55;n+=2){int k=n/2,c=k-1;
        vector<Edge>all;for(int p=0;p<n;p++)for(int q=0;q<n;q++)if(p!=q)all.push_back({p,q});
        for(int m=k+3;m<=k+6;m++)for(int i=0;i<300;i++){
            vector<Edge>E;
            if(i%3==0){shuffle(all.begin(),all.end(),rng);E.assign(all.begin(),all.begin()+m);}
            else {
                int d=1+rng()%(n-1),e=1+rng()%(n-2);if(e>=d)++e;
                if(i%3==1)e=(2*d)%n;
                int a=1+rng()%(m-1);
                vector<int>P(n);iota(P.begin(),P.end(),0);
                shuffle(P.begin(),P.end(),rng);for(int j=0;j<a;j++)E.push_back({P[j],(P[j]+d)%n});
                shuffle(P.begin(),P.end(),rng);for(int j=0;j<m-a;j++)E.push_back({P[j],(P[j]+e)%n});
            }
            check(n,E,cases,eq,sync);
        }
        if(n%3==0)continue;
        auto A=interval(n-2,{c,2*c});auto B=interval(n-1,{c,2*c});
        for(int p=0;p<n;p++){
            vector<Edge>E;for(auto[s,t]:A)E.push_back({(s+p)%n,(t+p)%n});check(n,E,cases,eq,sync);
            E.clear();for(auto[s,t]:B)E.push_back({(s+p)%n,(t+p)%n});check(n,E,cases,eq,sync);
            for(int j=0;j<int(E.size());j++){auto F=E;F.erase(F.begin()+j);check(n,F,cases,eq,sync);}
        }
    }
    cout<<"random and all translated witnesses n<=55 cases="<<cases<<" sync="<<sync<<" equality="<<eq<<endl;
}
int main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;
    if(mode==0||mode==1)intervalCensus();
    if(mode==0||mode==2)pairCensus();
    if(mode==0||mode==3){nearRare(17);nearRare(19);nearRare(21);}
    if(mode==0||mode==4)randomChecks();
}
