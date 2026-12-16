// Exact independent diagnostics for the general staggered half-turn theorem.
// Compile g++ -std=c++17 -O3; modes 1 (census), 2 (random/witness).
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
bool extremal(int k,int e,Mask A,Mask H){
    int n=2*k,a=__builtin_popcountll(A);
    if(a<1||a>e||__builtin_popcountll(H)!=k+e-a)return false;
    for(int p=0;p<n;p++)if((A>>p)&1){
        Mask B=0,J=0;
        for(int i=0;i<a;i++)B|=Mask(1)<<((p+i)%n);
        for(int i=-k+a;i<e;i++)J|=Mask(1)<<((p+i+n)%n);
        if(A==B&&H==J)return true;
    }
    return false;
}
void check(int k,int e,Mask A,Mask H,uint64_t &cases,uint64_t &eq){
    int n=2*k;assert(A&&H&&gcd(k,e)==1);
    int m=__builtin_popcountll(A)+__builtin_popcountll(H);assert(m>=k+e);
    vector<Edge>E;for(int p=0;p<n;p++){if((A>>p)&1)E.push_back({p,(p+e)%n});if((H>>p)&1)E.push_back({p,(p+k)%n});}
    int t=threshold(n,E),D=(k-1)*(n-e)+k;bool ex=extremal(k,e,A,H);
    if(t<0||t>D||(t==D)!=ex){cerr<<"FAIL k="<<k<<" e="<<e<<" A="<<A<<" H="<<H<<" threshold="<<t<<" D="<<D<<" ex="<<ex<<endl;abort();}
    ++cases;if(ex)++eq;
}
void census(){
    for(int k=4;k<=6;k++)for(int e=1;e<k;e++)if(gcd(k,e)==1&&(k<6||e==5)){
        int n=2*k;Mask N=Mask(1)<<n;uint64_t cases=0,eq=0;
        for(Mask A=1;A<N;A+=2)for(Mask H=1;H<N;H++)if(__builtin_popcountll(A)+__builtin_popcountll(H)>=k+e)check(k,e,A,H,cases,eq);
        cout<<"normalized census k="<<k<<" e="<<e<<" cases="<<cases<<" equality="<<eq<<endl;
    }
}
void randomChecks(){
    mt19937 rng(9706);uint64_t cases=0,eq=0;
    for(int k=4;k<=20;k++)for(int e=1;e<k;e++)if(gcd(k,e)==1){
        int n=2*k;vector<int>P(n);iota(P.begin(),P.end(),0);
        for(int i=0;i<25;i++){
            int m=k+e+rng()%min(5,2*n-k-e+1),a=1+rng()%(m-1);
            if(a>n||m-a>n){--i;continue;}
            Mask A=0,H=0;shuffle(P.begin(),P.end(),rng);for(int j=0;j<a;j++)A|=Mask(1)<<P[j];shuffle(P.begin(),P.end(),rng);for(int j=0;j<m-a;j++)H|=Mask(1)<<P[j];check(k,e,A,H,cases,eq);
        }
        for(int a=1;a<=e;a++){
            // Every translation at small orders; representative translations at larger orders.
            for(int p=0;p<n;p+=(k<=8?1:n)){
                Mask A=0,H=0;for(int j=0;j<a;j++)A|=Mask(1)<<((p+j)%n);for(int j=-k+a;j<e;j++)H|=Mask(1)<<((p+j+n)%n);
                check(k,e,A,H,cases,eq);
                for(int i=0;i<n;i++)if(!((A>>i)&1)){check(k,e,A|(Mask(1)<<i),H,cases,eq);break;}
                for(int i=0;i<n;i++)if(!((H>>i)&1)){check(k,e,A,H|(Mask(1)<<i),cases,eq);break;}
            }
        }
    }
    cout<<"random/witness/one-extension through k=20 cases="<<cases<<" equality="<<eq<<endl;
}
int main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;if(mode==0||mode==1)census();if(mode==0||mode==2)randomChecks();}
