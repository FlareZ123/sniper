#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using U=__uint128_t;
using Col=array<uint16_t,9>;
struct Hash { size_t operator()(U x)const {return hash<uint64_t>()((uint64_t)x)^hash<uint64_t>()((uint64_t)(x>>64))*0x9e3779b97f4a7c15ull;} };
int a=22,b=17,F=6;
long long profiles=0, degree_cases=0, pair_pass=0, graphs=0, degree_graphs=0, baseline_graphs=0, packs=0, nodes=0;
int pop(int x){return __builtin_popcount((unsigned)x);}
int pc(uint64_t x){return __builtin_popcountll(x);}
int ceildiv(int x,int y){return x>=0?(x+y-1)/y:x/y;}
// Canonical incidence columns, modulo row and column permutations.
U canon(const Col& c,int d){
    vector<pair<vector<int>,int>> rows;
    for(int i=0;i<d;i++){
        vector<int> s,deg;
        for(int j=0;j<d;j++)if(i!=j){int k=0;for(int z:c)k+=((z>>i&1)&&(z>>j&1));s.push_back(k);}
        sort(s.begin(),s.end());for(int z:c)if(z>>i&1)deg.push_back(pop(z));sort(deg.begin(),deg.end());
        s.insert(s.end(),deg.begin(),deg.end());rows.push_back({s,i});
    }
    sort(rows.begin(),rows.end());vector<int> p(d);for(int i=0;i<d;i++)p[i]=rows[i].second;
    vector<pair<int,int>> gr;
    for(int l=0,r;l<d;l=r){r=l+1;while(r<d&&rows[l].first==rows[r].first)r++;if(r-l>1)gr.push_back({l,r});}
    U best=~U(0);
    function<void(int)> rec=[&](int g){
        if(g==(int)gr.size()){
            Col z{};for(int v=0;v<9;v++)for(int i=0;i<d;i++)z[v]|=((c[v]>>p[i])&1)<<i;
            sort(z.begin(),z.end());U k=0;for(int x:z)k=(k<<d)|x;best=min(best,k);return;
        }
        auto [l,r]=gr[g];do{rec(g+1);}while(next_permutation(p.begin()+l,p.begin()+r));
    };
    rec(0);return best;
}
vector<Col> build(int F){
    vector<Col> curr(1);
    for(int d=0;d<F;d++){
        unordered_set<U,Hash> seen;vector<Col> next;
        for(auto c:curr)for(int i=0;i<9;i++){
            if(i&&c[i]==c[i-1])continue;
            for(int j=i+1;j<9;j++){
                if(j>i+1&&c[j]==c[j-1])continue;
                for(int k=j+1;k<9;k++){
                    if(k>j+1&&c[k]==c[k-1])continue;
                    Col cc=c;cc[i]|=1<<d;cc[j]|=1<<d;cc[k]|=1<<d;sort(cc.begin(),cc.end());
                    U key=canon(cc,d+1);
                    if(seen.insert(key).second){Col z;for(int v=8;v>=0;v--){z[v]=key&((1<<(d+1))-1);key>>=d+1;}next.push_back(z);}
                }
            }
        }
        curr.swap(next);cerr<<"F="<<d+1<<" patterns="<<curr.size()<<"\n";
    }
    return curr;
}
Col C;int bs[9],fv[9],fr[9][9],ev[9],lo[9][9],hi[9][9],ma[9],mi[9];
int minwedge(int m){int d=2*m/8,r=2*m%8;return (8-r)*d*(d-1)/2+r*d*(d+1)/2;}
bool bounds(int x,int y,int bx,int by,int &l,int &h){
    int ex=84+a-14*bx+5*fv[x],ey=84+a-14*by+5*fv[y];
    int K=63-3*(bx+by)+4*fr[x][y]+fv[x]+fv[y];
    l=max(0,ceildiv(K-min(ex,ey),7));h=min((7+fr[x][y])/2,-ceildiv(-K,7));return l<=h;
}
// Local graph on the eight nonpivot vertices, relabeled 0..7.
vector<pair<int,int>> edges;vector<int> tr;uint32_t tmask[56];uint64_t tinc[28];
int fedge[28],dl[8],dh[8],dg[8],req[28],lowE[8],Kp[8],fp[8],pvE,pvb;
vector<int> eligible;uint32_t G;
// Exact triangle decomposition of a specified multigraph into DISTINCT triangles.
bool decompose(uint64_t cand,int left){
    if(!left){for(int e:req)assert(!e);return true;}
    uint64_t choices=0;int best=100;
    for(int e=0;e<28;e++)if(req[e]){
        uint64_t c=cand&tinc[e];int n=pc(c);if(n<req[e])return false;
        if(n<best){best=n;choices=c;}
    }
    while(choices){int i=__builtin_ctzll(choices);choices&=choices-1;cand&=~(1ull<<i);
        uint32_t m=tmask[i];bool ok=true;for(uint32_t x=m;x;x&=x-1)if(!req[__builtin_ctz(x)])ok=false;
        if(!ok)continue;uint64_t cc=cand;
        for(uint32_t x=m;x;x&=x-1){int e=__builtin_ctz(x);if(!--req[e])cc&=~tinc[e];}
        bool yes=decompose(cc,left-1);
        for(uint32_t x=m;x;x&=x-1)req[__builtin_ctz(x)]++;
        if(yes)return true;
    }
    return false;
}
void graph_check(){
    graphs++;for(int i=0;i<8;i++)if(dg[i]<dl[i]||dg[i]>dh[i]||((dg[i]-dl[i])&1))return;
    degree_graphs++;int base=0,bv[8]={};uint64_t independent=0;
    for(int i=0;i<56;i++){
        int m=pop(tmask[i]&G);if(!m){independent|=1ull<<i;continue;}
        int w=m-1;base+=w;for(int v=0;v<8;v++)if(tr[i]>>v&1)bv[v]+=w;
    }
    if(base>pvE)return;int nopt=pvE-base;
    for(int v=0;v<8;v++){
        int r=(7+fp[v]-dg[v])/2;
        int need=Kp[v]-7*r-bv[v];if(need<0||need>nopt)return;
    }
    if(pc(independent)<pvb)return;
    baseline_graphs++;
    for(int e=0;e<28;e++)req[e]=((G>>e&1)?0:1+fedge[e]);
    assert(accumulate(req,req+28,0)==3*pvb);
    if(decompose(independent,pvb))packs++;
}
void enumG(int pos,int left){
    if(!left){graph_check();return;}
    if((int)eligible.size()-pos<left)return;
    for(int i=pos;i<=(int)eligible.size()-left;i++){
        int e=eligible[i];auto [x,y]=edges[e];if(dg[x]>=dh[x]||dg[y]>=dh[y])continue;
        dg[x]++;dg[y]++;G|=1u<<e;enumG(i+1,left-1);G^=1u<<e;dg[x]--;dg[y]--;
    }
}
void pivot_check(){
    int p=0;for(int v=1;v<9;v++)if(make_pair(28-3*bs[v]+fv[v],ev[v])<make_pair(28-3*bs[p]+fv[p],ev[p]))p=v;
    int labels[8],j=0;for(int v=0;v<9;v++)if(v!=p)labels[j++]=v;
    pvE=ev[p];pvb=bs[p];
    for(int i=0;i<8;i++){
        int v=labels[i];fp[i]=fr[p][v];Kp[i]=63-3*(bs[p]+bs[v])+4*fp[i]+fv[p]+fv[v];
        dl[i]=7+fp[i]-2*hi[p][v];dh[i]=min(7,7+fp[i]-2*lo[p][v]);
        assert(dl[i]>=0);
    }
    eligible.clear();for(int e=0;e<28;e++){auto[x,y]=edges[e];fedge[e]=pop(C[p]&C[labels[x]]&C[labels[y]]);if(!fedge[e])eligible.push_back(e);}
    G=0;fill(dg,dg+8,0);enumG(0,28-3*pvb+fv[p]);
}
void check(){
    pair_pass++;
    for(int x=0;x<9;x++){
        int ls=0,hs=0;for(int y=0;y<9;y++)if(x!=y){ls+=lo[x][y];hs+=hi[x][y];}
        if(ls>3*bs[x]||hs<3*bs[x])return;
        // Minimum wedge count compatible with each pair interval and the degree sum.
        int m=28-3*bs[x]+fv[x],dp[57],ndp[57];fill(dp,dp+57,100000);dp[0]=0;
        for(int y=0;y<9;y++)if(x!=y){
            fill(ndp,ndp+57,100000);
            for(int r=lo[x][y];r<=hi[x][y];r++){
                int d=7+fr[x][y]-2*r;if(d<0||d>7)continue;
                for(int j=0;j+d<=56;j++)ndp[j+d]=min(ndp[j+d],dp[j]+d*(d-1)/2);
            }
            copy(ndp,ndp+57,dp);
        }
        if(m<0||m>28||2*dp[2*m]>3*ev[x])return;
    }
    degree_cases++;pivot_check();
}
void degree_dfs(int v,int left){
    nodes++;if(v==9){if(!left)check();return;}
    int mx=0,mn=0;for(int y=v+1;y<9;y++){mx+=ma[y];mn+=mi[y];}
    int low=max(mi[v],left-mx),high=min(ma[v],left-mn);
    if(v&&C[v]==C[v-1])low=max(low,bs[v-1]);
    for(int x=low;x<=high;x++){
        bool ok=true;for(int y=0;y<v;y++)if(!bounds(v,y,x,bs[y],lo[v][y],hi[v][y])){ok=false;break;}
        if(!ok)continue;for(int y=0;y<v;y++){lo[y][v]=lo[v][y];hi[y][v]=hi[v][y];}
        bs[v]=x;ev[v]=84+a-14*x+5*fv[v];degree_dfs(v+1,left-x);
    }
}
int main(int argc,char**argv){
    if(argc>1)a=stoi(argv[1]);b=39-a;F=a+4*b-84;assert(F>=0&&F<=9);
    for(int x=0;x<8;x++)for(int y=x+1;y<8;y++)edges.push_back({x,y});
    for(int x=0;x<256;x++)if(pop(x)==3)tr.push_back(x);
    for(int i=0;i<56;i++)for(int e=0;e<28;e++){auto[x,y]=edges[e];if((tr[i]>>x&1)&&(tr[i]>>y&1)){tmask[i]|=1u<<e;tinc[e]|=1ull<<i;}}
    auto reps=build(F);profiles=reps.size();
    for(auto c:reps){
        C=c;bool ok=true;
        for(int x=0;x<9;x++){
            fv[x]=pop(C[x]);for(int y=0;y<9;y++)fr[x][y]=pop(C[x]&C[y]);mi[x]=100;ma[x]=-1;
            for(int bx=0;bx<=min((84+a+5*fv[x])/14,(28+fv[x])/3);bx++){
                int m=28-3*bx+fv[x],e=84+a-14*bx+5*fv[x];
                if(m>28||e<0||2*minwedge(m)>3*e)continue;mi[x]=min(mi[x],bx);ma[x]=max(ma[x],bx);
            }
            if(ma[x]<mi[x]){ok=false;break;}
        }
        if(ok)degree_dfs(0,4*b);
    }
    cout<<"patterns "<<profiles<<" degree cases "<<degree_cases<<" graphs "<<graphs<<" degree graphs "<<degree_graphs<<" baseline graphs "<<baseline_graphs<<" feasible packs "<<packs<<"\n";
    if(a==22){assert(profiles==4251&&degree_cases==121&&graphs==73137084&&degree_graphs==785316&&baseline_graphs==39&&packs==0);cout<<"PASS (22,17) impossible\n";}
    return 0;
}
