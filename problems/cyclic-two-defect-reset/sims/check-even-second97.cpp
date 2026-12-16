// Exact independent diagnostics for the half-turn theorem and
// second even plateau. Compile g++ -std=c++17 -O3, run modes 1..4.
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
int step(int n,Edge x){return (x.second-x.first+n)%n;}
int T(int n){return (n/2-1)*(n-1);}
bool extremal(int n,const vector<Edge>& E){
    int k=n/2,m=E.size(),c=k-1;
    if(m!=k+2&&(k%2||m!=k+3))return false;
    for(int p0=0;p0<n;p0++){
        bool ok=true;int a=0,b=0;
        for(auto z:E){int d=step(n,z),w=n-d,s=(z.first-p0+n)%n;
            if((w!=2*c&&w!=(k%2?k:c))||s<w){ok=false;break;}
            if(w==2*c)++a;else ++b;
        }
        if(ok&&a&&b)return true;
        if(k%2){
            a=b=0;ok=true;
            for(auto z:E){int d=step(n,z),s=(z.first-p0+n)%n;
                if(d==2&&s==0)++a;
                else if(d==k&&(s<=1||s>=k+1))++b;
                else {ok=false;break;}
            }
            if(ok&&a==1&&b==k+1)return true;
        }
    }
    return false;
}
void check(int n,const vector<Edge>& E,uint64_t &cases,uint64_t &eq,uint64_t &sync){
    int k=n/2,m=E.size(),g=n;
    for(auto z:E)g=gcd(g,step(n,z));
    int t=threshold(n,E);++cases;assert((t>=0)==(g==1));if(t<0)return;++sync;
    int M=T(n)+(k%2&&m==k+2);bool equality=t==M;
    if(t>M || equality!=extremal(n,E) || ((k%2?m>=k+3:m>=k+4)&&t>=T(n))){
        cerr<<"FAIL n="<<n<<" m="<<m<<" t="<<t<<" E=";for(auto[p,q]:E)cerr<<p<<":"<<q<<" ";cerr<<endl;abort();
    }
    if(equality)++eq;
}
void pairCensus(){
    uint64_t cases=0;
    for(int n=16;n<=100;n+=2){int k=n/2;
        for(int d=1;d<n;d++)for(int e=d+1;e<n;e++)if(gcd(n,gcd(d,e))==1){
            vector<bool>S(n);S[0]=true;int dia=0;
            while(count(S.begin(),S.end(),true)<n){auto U=S;for(int x=0;x<n;x++)if(S[x]){U[(x+d)%n]=true;U[(x+e)%n]=true;}S=U;++dia;}
            bool exceptional=d+e==n||(2*d)%n==e||(2*e)%n==d||e-d==k||d==k||e==k;
            assert(dia<=k-2||exceptional);++cases;
        }
    }
    cout<<"even additive diameter pair cases="<<cases<<endl;
}
void nearRare(int n){
    int k=n/2,d=k%2?k:k+1;uint64_t cases=0,eq=0,sync=0;
    for(vector<int>H:vector<vector<int>>{{0},{0,1},{0,2},{0,1,2}})
        for(int m=k+2;m<=k+4;m++){
            vector<Edge>E;for(int p:H)E.push_back({p,(p+2)%n});
            auto dfs=[&](auto&&self,int s,int l)->void{if(!l){check(n,E,cases,eq,sync);return;}for(int p=s;p<=n-l;p++){E.push_back({p,(p+d)%n});self(self,p+1,l-1);E.pop_back();}};
            dfs(dfs,0,m-int(H.size()));
        }
    cout<<"near-rare n="<<n<<" cases="<<cases<<" sync="<<sync<<" equality="<<eq<<endl;
}
void randomChecks(){
    mt19937 rng(9705);uint64_t cases=0,eq=0,sync=0;
    for(int n=16;n<=56;n+=2){int k=n/2,c=k-1;
        vector<Edge>all;for(int p=0;p<n;p++)for(int q=0;q<n;q++)if(p!=q)all.push_back({p,q});
        for(int m=k+2;m<=k+4;m++)for(int i=0;i<300;i++){
            vector<Edge>E;
            if(i%4==0){shuffle(all.begin(),all.end(),rng);E.assign(all.begin(),all.begin()+m);}
            else {
                int d=1+rng()%(n-1),e=1+rng()%(n-2);if(e>=d)++e;
                if(i%4==1){d=1+2*(rng()%k);e=(2*d)%n;if(!e)e=2;}
                if(i%4==2){d=k;e=1+rng()%(n-2);if(e>=k)++e;}
                int a=1+rng()%(m-1);
                vector<int>P(n);iota(P.begin(),P.end(),0);
                shuffle(P.begin(),P.end(),rng);for(int j=0;j<a;j++)E.push_back({P[j],(P[j]+d)%n});
                shuffle(P.begin(),P.end(),rng);for(int j=0;j<m-a;j++)E.push_back({P[j],(P[j]+e)%n});
            }
            check(n,E,cases,eq,sync);
        }
        vector<Edge>B;for(int w:{2*c,k%2?k:c})for(int p=w;p<n;p++)B.push_back({p,p-w});
        for(int p=0;p<n;p++){
            vector<Edge>E;for(auto[s,t]:B)E.push_back({(s+p)%n,(t+p)%n});check(n,E,cases,eq,sync);
            if(k%2){E={{p,(p+2)%n}};for(int i=-k+1;i<=1;i++){int s=(p+i+n)%n;E.push_back({s,(s+k)%n});}check(n,E,cases,eq,sync);}
            else for(int j=0;j<int(E.size());j++){auto F=E;F.erase(F.begin()+j);check(n,F,cases,eq,sync);}
        }
    }
    cout<<"random and all translated witnesses n<=56 cases="<<cases<<" sync="<<sync<<" equality="<<eq<<endl;
}
int main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;
    if(mode==0||mode==1)pairCensus();
    if(mode==0||mode==2){nearRare(16);nearRare(18);}
    if(mode==0||mode==3)randomChecks();
}
