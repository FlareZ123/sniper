// Exact enumeration of all fixed-colour overload patterns of cost <=15.
// Companion to Agent92's one-vertex row bound, extended to emit every
// near-optimal pattern (not just one satisfying assignment).
#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using A7=array<int,7>;
int rm(int r,int e){for(int k=0;k<=7;k++)if(4*r+e<=14+max(0,r-2)*k-max(0,k-(7-r+e)))return k;abort();}
vector<A7> profiles(int lim){vector<A7>P;A7 r;function<void(int,int,int)>go=[&](int i,int s,int cost){if(i==7){if(s==33&&cost<=lim)P.push_back(r);return;}int e=i>=2,lo=i==0||i==2?e:r[i-1];for(int j=lo;j<=6+e;j++){if(s+j>33||cost+rm(j,e)>lim)continue;r[i]=j;go(i+1,s+j,cost+rm(j,e));}};go(0,0,0);return P;}
int hits[256][256],pop[256],base3[256],pw[8],mask2[6561];int limit=14;A7 R;int choice[7];
long long tested=0,passed=0,states=0,witnesses=0;int maxIn[3][16],minOut[3][16];
struct Opt{int b,omit,cost;};vector<Opt>ops[7];int dp[8][15][3],memo[8][6561];
// Store unique (D, overload, exact-two outside) masks after canonicalizing the shared diagonal miss rectangle.
struct Pattern{U O,M;bool operator==(const Pattern&x)const{return O==x.O&&M==x.M;}};struct Hash{size_t operator()(const Pattern&x)const{return x.O*0x9e3779b97f4a7c15ull^(x.M*0xc2b2ae3d27d4eb4full);}};
unordered_set<Pattern,Hash> patterns[3][16];bool collect=true;int bestInside=0;
void save(int score){int misscol=0;for(int d=0;d<7;d++)if(choice[d]&128)misscol|=1<<d;int missrow=124;int t=2-pop[(127^missrow)&misscol];if(t<0||t>2)abort();
 // Canonical simultaneous relabeling: categories (both, row only, col only, neither), sorted original labels within each.
 int p[7],k=0;for(int j=0;j<4;j++)for(int a=0;a<7;a++){int cat=((missrow>>a&1)?0:2)+((misscol>>a&1)?0:1);if(cat==j)p[a]=k++;}
 U O=0,M=0;int in=0,out=0;for(int b=0;b<7;b++)for(int d=0;d<7;d++){int load=pop[R[b]&choice[d]],z=((missrow>>b&1)&&(misscol>>d&1));U bit=1ull<<(7*p[b]+p[d]);if(load>=3){O|=bit;if(z)in++;else out++;}else if(!z&&load==2)M|=bit;}
 if(in+out!=score)abort();witnesses++;maxIn[t][score]=max(maxIn[t][score],in);minOut[t][score]=min(minOut[t][score],out);
 if(collect)patterns[t][score].insert({O,M});
}
void process(){tested++;int costs[256]={};for(int m:R)for(int b=0;b<256;b++)costs[b]+=hits[m][b];
 int mini[7][7][2];for(int d=0;d<7;d++)for(int k=0;k<7;k++)for(int e=0;e<2;e++)mini[d][k][e]=99;
 for(int d=0;d<7;d++)for(int b=0;b<256;b++)if(!(b>>d&1)){int omit=(255^(1<<d))^b,k=pop[omit&127],e=omit>>7;mini[d][k][e]=min(mini[d][k][e],costs[b]);}
 for(int j=0;j<=7;j++)for(int k=0;k<=14;k++)for(int e=0;e<=2;e++)dp[j][k][e]=99;dp[7][0][0]=0;
 for(int d=6;d>=0;d--)for(int k=0;k<=14;k++)for(int e=0;e<=2;e++)for(int t=0;t<=min(6,k);t++)for(int s=0;s<=min(1,e);s++)dp[d][k][e]=min(dp[d][k][e],mini[d][t][s]+dp[d+1][k-t][e-s]);
 if(dp[0][14][2]>limit)return;passed++;
 for(int d=0;d<7;d++){ops[d].clear();for(int b=0;b<256;b++)if(!(b>>d&1)&&costs[b]<=limit){int omit=(255^(1<<d))^b;ops[d].push_back({b,omit,costs[b]});}sort(ops[d].begin(),ops[d].end(),[](Opt a,Opt b){return a.cost<b.cost;});}
 // Only memoize infeasible states, not feasible states: all distinct column systems must be emitted.
 for(int j=0;j<8;j++)fill(memo[j],memo[j]+6561,-1);
 function<bool(int,int,int,int,int)>go=[&](int d,int state,int k,int e,int budget){if(d==7){if(state==6560){save(limit-budget);return true;}return false;}if(k<0||e<0||dp[d][k][e]>budget)return false;if(memo[d][state]>=budget)return false;states++;
 int forced=0;for(int c=0;c<8;c++){int remaining=2-(state/pw[c])%3,eligible=7-d-(c<7&&c>=d);if(remaining>eligible)return false;if(remaining==eligible&&remaining>0&&c!=d)forced|=1<<c;}
 bool found=false;for(auto o:ops[d]){if(o.cost>budget)break;if(o.omit&mask2[state]||(o.omit&forced)!=forced)continue;int t=pop[o.omit&127],s=o.omit>>7;if(t>k||s>e||dp[d+1][k-t][e-s]>budget-o.cost)continue;choice[d]=o.b;found=go(d+1,state+base3[o.omit],k-t,e-s,budget-o.cost)||found;}
 if(!found)memo[d][state]=max(memo[d][state],budget);return found;};go(0,0,14,2,limit);
}
int main(int argc,char**argv){limit=argc>1?atoi(argv[1]):14;int skip=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):10000;collect=argc<=4||atoi(argv[4]);for(int a=0;a<256;a++){pop[a]=__builtin_popcount(a);for(int b=0;b<256;b++)hits[a][b]=__builtin_popcount(a&b)>=3;}pw[0]=1;for(int i=1;i<8;i++)pw[i]=3*pw[i-1];for(int a=0;a<256;a++)for(int i=0;i<8;i++)if(a>>i&1)base3[a]+=pw[i];for(int s=0;s<6561;s++)for(int i=0;i<8;i++)if((s/pw[i])%3==2)mask2[s]|=1<<i;for(int t=0;t<3;t++)for(int k=0;k<16;k++)minOut[t][k]=99;
 auto P=profiles(limit);cerr<<"profiles "<<P.size()<<"\n";int idx=0;for(auto p:P){if(idx<skip||idx>=end){idx++;continue;}int cnt=0,occ[7]={};vector<int>options[7];for(int i=0;i<7;i++)for(int x=0;x<128;x++)if(!(x>>i&1)&&pop[x]==6-p[i]+(i>=2))options[i].push_back(x);vector<int>order{0,1,2,3,4,5,6};sort(order.begin(),order.end(),[&](int a,int b){return options[a].size()<options[b].size();});function<void(int)>go=[&](int k){if(k==7){cnt++;process();return;}int i=order[k];for(int x:options[i]){bool ok=true;for(int z=x;z;z&=z-1)if(occ[__builtin_ctz(z)]==2){ok=false;break;}if(!ok)continue;R[i]=((127^(1<<i))^x)|(i>=2?128:0);for(int z=x;z;z&=z-1)occ[__builtin_ctz(z)]++;go(k+1);for(int z=x;z;z&=z-1)occ[__builtin_ctz(z)]--;}};go(0);cerr<<idx<<" ";for(int x:p)cerr<<x<<" ";cerr<<"count "<<cnt<<" cumulative "<<tested<<" aggregate-pass "<<passed<<" exact-states "<<states<<" witnesses "<<witnesses<<"\n";idx++;}
 cerr<<"DONE tested="<<tested<<" passed="<<passed<<" states="<<states<<" witnesses="<<witnesses<<"\n";
 for(int t=0;t<3;t++)for(int k=0;k<=limit;k++)if(minOut[t][k]<99){cerr<<"t="<<t<<" score="<<k<<" maxInside="<<maxIn[t][k]<<" minOutside="<<minOut[t][k]<<" patterns="<<patterns[t][k].size()<<"\n";for(auto p:patterns[t][k])cout<<t<<" "<<k<<" "<<p.O<<" "<<p.M<<"\n";}
}
