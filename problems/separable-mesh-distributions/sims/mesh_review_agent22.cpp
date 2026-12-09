#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using I=uint64_t;
using Key=array<int,3>; using Dist=map<Key,I>;
const int MASK=511, NN=9;
// Last-cut grammar: left is arbitrary, right is indecomposable under root sign.
Dist combine(const Dist& L,const Dist& H,int e,int theta,int R,int A,int B){
    Dist out;
    int lq=2+1-e, rq=e, lc=6+2-2*e, rc=2*e;
    int al=!(A>>lq&1),ar=!(A>>rq&1),bl=!(B>>lq&1),br=!(B>>rq&1);
    int cl=!(R>>lc&1),cr=!(R>>rc&1);
    for(auto const& [l,wl]:L)for(auto const& [h,wh]:H){
        Key k={al*l[0]+ar*h[0],bl*l[1]+br*h[1],cl*l[2]+cr*h[2]+(e==theta?l[0]*h[1]:0)};
        out[k]+=wl*wh;
    }
    return out;
}
void add(Dist& a,const Dist& b){for(auto const& [k,w]:b)a[k]+=w;}
int rank4(int a,int b,int c,int d){int q[4]={a,b,c,d};int r=0;for(int i=0;i<4;i++){int t=1;for(int j=0;j<4;j++)t+=q[j]<q[i];r=10*r+t;}return r;}
bool avoids(const vector<int>& p){int n=p.size();for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)for(int l=k+1;l<n;l++){int r=rank4(p[i],p[j],p[k],p[l]);if(r==2413||r==3142)return false;}return true;}
// Count cells by direct third-point rank; no sum/skew decomposition.
void direct_hist(const vector<int>& p,vector<vector<I>>& hist){int n=p.size();int occ[2][512]={};
    for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
        int a=min(p[i],p[j]),b=max(p[i],p[j]),m=0;
        for(int k=0;k<n;k++)if(k!=i&&k!=j){int x=(k>i)+(k>j),y=(p[k]>a)+(p[k]>b);m|=1<<(3*x+y);}
        occ[p[i]>p[j]][m]++;
    }
    for(int e=0;e<2;e++){
        // Subset zeta transform: shade R iff occupied subset of complement(R).
        for(int b=0;b<9;b++)for(int m=0;m<512;m++)if(m>>b&1)occ[e][m]+=occ[e][m^(1<<b)];
        for(int R=0;R<512;R++)hist[512*e+R][occ[e][MASK^R]]++;
    }
}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):NN;assert(1<=N&&N<=10);
    vector<vector<vector<I>>> hist(N+1);vector<I> totals(N+1);
    for(int n=1;n<=N;n++){
        hist[n]=vector<vector<I>>(1024,vector<I>(n*(n-1)/2+1));vector<int> p(n);iota(p.begin(),p.end(),1);
        do{if(avoids(p)){totals[n]++;direct_hist(p,hist[n]);}}while(next_permutation(p.begin(),p.end()));
        cout<<"direct n="<<n<<" separables="<<totals[n]<<endl;
    }
    uint64_t checks=0;
    for(int theta=0;theta<2;theta++)for(int R=0;R<512;R++){
        int A=0,B=0;
        for(int i=0;i<2;i++)for(int j=0;j<2;j++){
            if(R>>(3*i+j+theta)&1)A|=1<<(2*i+j);
            if(R>>(3*(i+1)+j+1-theta)&1)B|=1<<(2*i+j);
        }
        vector<array<Dist,2>> decomp(N+1);vector<Dist> all(N+1);Dist leaf={{{1,1,0},1}};all[1]=leaf;
        for(int n=1;n<=N;n++){
            if(n>1){for(int e=0;e<2;e++)for(int i=1;i<n;i++){
                int j=n-i;Dist const& right=j==1?leaf:decomp[j][1-e];
                add(decomp[n][e],combine(all[i],right,e,theta,R,A,B));
            }add(all[n],decomp[n][0]);add(all[n],decomp[n][1]);}
            vector<I> got(n*(n-1)/2+1);for(auto const& [k,w]:all[n])got.at(k[2])+=w;
            if(got!=hist[n][theta*512+R]){cerr<<"mismatch theta="<<theta<<" R="<<R<<" n="<<n<<endl;return 1;}
            checks++;
        }
    }
    cout<<"PASS: "<<checks<<" exact histograms via avoidance-filtered permutations and last-cut DP\n";
}
