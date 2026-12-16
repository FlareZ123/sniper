#include <random>
#define main near_main
#include "golden_switch_exterior_agent10.cpp"
#undef main
int main(){mt19937 rng(293887);long long checks=0,strict=0,checkedDirections=0,strongerDirections=0;for(int r:{10,11})for(int z=0;z<12;z++){int q=7,n=r+q,full=(1<<n)-1;vector<int> row(q,(1<<r)-1);vector<pair<int,int>> opts;for(int i=0;i<q;i++)for(int j=0;j<r;j++)if(i!=j)opts.push_back({i,j});shuffle(opts.begin(),opts.end(),rng);int e=(z<4?12:z<8?24:35);for(int k=0;k<e;k++)row[opts[k].first]^=1<<opts[k].second;if(z==0){for(int i=0;i<q;i++)row[i]=1<<i;} // many switches
 vector<int> adj(n);for(int i=0;i<q;i++)for(int v=row[i];v;v&=v-1){int j=ct(v);adj[r+i]|=1<<j;adj[j]|=1<<(r+i);}vector<unsigned char> a(1<<n);for(int s=1;s<=full;s++){int i=ct(s),v=s&(s-1);a[s]=max<int>(a[v],1+a[v&~adj[i]]);}assert(a[full]==r);vector<int> sw;for(int s=0;s<=full;s++)if(pc(s)==r&&a[s]==r)sw.push_back(full^s);Oracle o(r,row);o.buildStrong();int g=o.sz.size();auto code=[&](int mask){int s=0;for(int i=0;i<g;i++)s+=pc(mask&o.grpMask[i])*o.stride[i];return s;};vector<vector<vector<unsigned char>>> ok(o.t+1,vector<vector<unsigned char>>(o.t+1,vector<unsigned char>(o.N)));for(int j=1;j<=o.t;j++)for(int b=0;b<=o.t-j;b++)for(int s:o.strongEligible[j][b])ok[j][b][s]=1;
 // Check both labeled and same-side-twin compressed representations.
 for(int it=0;it<3000;it++){int u=rng()&full,cc=code(u),h=0;for(int l:sw)h=max<int>(h,a[u&l]);assert(o.st[cc].a==a[u]);for(int j=1;j<=o.t;j++){bool old=a[u]<=r-j&&pc(u>>r)<=q-j;int lo=99,hi=-1;for(int v=u;;v=(v-1)&u){if(pc(v)==r-j&&a[v]==r-j){lo=min<int>(lo,a[full^v]);hi=max<int>(hi,a[full^v]);}if(!v)break;}for(int b=0;b<=o.t-j;b++){bool expected=old&&h<=q-j&&hi<=q&&lo>=q-b;assert(expected==bool(ok[j][b][cc]));checks++;strict+=old&&!expected;}}}
 auto cs=cases(r);for(int it=0;it<12;it++){V w;for(auto&v:w)v=int(rng()%2001)-1000;auto&c=cs[rng()%cs.size()];I old=dot(o.support(c,w),w),now=dot(o.strongSupport(c,w),w);assert(now>=old);checkedDirections++;strongerDirections+=now>old; // chain checked too on smaller state spaces
 if(o.N<20000){auto [p,l]=o.chain(c,w);auto [p2,l2]=o.strongChain(c,w);assert(dot(p2,w)*l>=dot(p,w)*l2);checkedDirections++;strongerDirections+=dot(p2,w)*l>dot(p,w)*l2;}}
 }
 cout<<"EXACT exterior checks "<<checks<<" strict old/new "<<strict<<" direction comparisons "<<checkedDirections<<" strict improvements "<<strongerDirections<<"\n";
}
