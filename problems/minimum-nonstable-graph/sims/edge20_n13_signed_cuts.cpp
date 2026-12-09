// New exact maxima of signed clique objectives at n=13, omega=7.
// Objective directions are evaluated afresh; no n=12 bound is assumed.
// g++ -O3 -std=c++17 minimum-order13.cpp -o certify && ./certify
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using I=__int128_t; using L=int64_t;
using Vec=array<uint16_t,13>;
constexpr int n=13;
int C[32][32],U[13],M[13][1024],r;
const vector<array<int,7>> new_directions={
 {1,0,-1,0,0,0,0},
 {2,0,-1,0,0,0,0},
 {3,0,-1,0,0,0,0},
 {4,0,-1,0,0,0,0},
 {5,0,-1,0,0,0,0},
 {6,0,-1,0,0,0,0},
 {7,0,-1,0,0,0,0},
 {8,0,-1,0,0,0,0},
 {9,0,-1,0,0,0,0},
 {10,0,-1,0,0,0,0},
 {11,0,-1,0,0,0,0},
 {12,0,-1,0,0,0,0},
 {-2637,1710,-223,-2209,5794,-10000,0},
 {1008,-28,-924,1904,-3119,5000,0},
 {1,-1,1,-1,1,-1,0}
};
const vector<array<int,7>>& cuts(){return new_directions;}
L cut_value(const array<int,7>&w,const Vec&v){L z=w[6];for(int k=2;k<=r;k++)z+=(L)w[k-2]*v[k];return z;}
// Exact cut verification on the complete-multipartite exterior family.
int q,maskMax,sz[256],mult[256],dc[256],viol[256],diffs[256];vector<int>parts;vector<L>cutmax;uint64_t symleaves;
void symleaf(){Vec p{};for(int k=0;k<=r;k++)p[k]=C[r][k];for(int S=1;S<=maskMax;S++){int s=sz[S];for(int j=0;j<=dc[S];j++)p[s+j]+=mult[S]*C[dc[S]][j];}
 for(size_t i=0;i<cuts().size();i++){L z=cut_value(cuts()[i],p);cutmax[i]=max(cutmax[i],z);}symleaves++;}
void symdfs(int i,int lowerMask,int eq){if(i==r){symleaf();return;}for(int mask=lowerMask;mask<=maskMax;mask++){
 if(eq&viol[mask])continue;bool ok=true;for(int S=mask;S;S=(S-1)&mask)if(dc[S]>=r-sz[S]){ok=false;break;}if(!ok)continue;
 for(int S=mask;S;S=(S-1)&mask)dc[S]++;symdfs(i+1,mask,eq&~diffs[mask]);for(int S=mask;S;S=(S-1)&mask)dc[S]--;
}}
void runpart(){q=parts.size();if(q>r)return;maskMax=(1<<q)-1;int eq=0;for(int i=0;i<q-1;i++)if(parts[i]==parts[i+1])eq|=1<<i;
 for(int mask=0;mask<=maskMax;mask++){sz[mask]=__builtin_popcount((unsigned)mask);mult[mask]=1;viol[mask]=diffs[mask]=dc[mask]=0;for(int i=0;i<q;i++){int b=(mask>>(q-1-i))&1;if(b)mult[mask]*=parts[i];if(i<q-1){int c=(mask>>(q-2-i))&1;if(b>c)viol[mask]|=1<<i;if(b!=c)diffs[mask]|=1<<i;}}}symdfs(0,0,eq);
}
void partitions(int rem,int maxpart){if(rem==0){runpart();return;}if((int)parts.size()==r)return;for(int s=min(rem,maxpart);s>=1;s--){parts.push_back(s);partitions(rem-s,s);parts.pop_back();}}
void verify_cuts(int R){r=R;cutmax.assign(cuts().size(),INT64_MIN);symleaves=0;parts.clear();partitions(n-r,n-r);cout<<"cuts r="<<r<<" leaves="<<symleaves<<" maxima=";for(L z:cutmax)cout<<' '<<z;cout<<endl;}
int main(){
 for(int i=0;i<32;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 verify_cuts(7);
 return 0;
}
