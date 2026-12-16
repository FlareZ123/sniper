#include <bits/stdc++.h>
using namespace std;const int ALL=511;int bit(int x){return 1<<x;}int pc(int x){return __builtin_popcount((unsigned)x);}int D[5];
bool feasible(const array<int,5>&s){int j=0;while(j<5&&pc(s[j])<2)j++;if(j==5)return true;for(int v=s[j];v;v&=v-1){int first=v&-v,cur=first;for(int k=0;k<5;k++){int t=s[(j+k)%5];if(!t){if(cur)cur=ALL;}else if(pc(t)==1){cur=cur&t?ALL:(cur?t:0);}else{int x=cur&t;if(x==t)cur=t;else if(x)cur=t^x;else cur=0;}if(!cur)break;}if(cur&first)return true;}return false;}
long long counts[12]{};ofstream out;int A,C;
void emit(const array<int,5>&s){int n=0;for(int x:s)n+=pc(x);counts[n]++;out<<A<<' '<<C<<' '<<n;for(int e=0;e<5;e++)for(int x=s[e];x;x&=x-1)out<<' '<<e<<' '<<__builtin_ctz(x);out<<'\n';}
void generate(int a,int c){A=a;C=c;array<vector<int>,5>L;array<int,5>s{};for(int e=0;e<5;e++){int p=D[e]&~(bit(a)|bit(c));if((D[e]&bit(a))==0||(D[e]&bit(c))==0)p=0;for(int x=p;;x=(x-1)&p){int n=pc(x);if(n<=2)L[e].push_back(x);else if(n==3){s[e]=x;emit(s);s[e]=0;}if(!x)break;}}
 auto rec=[&](auto&&self,int e)->void{if(e==5)return;for(int x:L[e]){s[e]=x;if(feasible(s)){self(self,e+1);}else{bool ok=true;for(int j=0;j<=e&&ok;j++){int z=s[j];for(int y=z;y;y&=y-1){s[j]=z^(y&-y);if(!feasible(s)){ok=false;break;}}s[j]=z;}if(ok)emit(s);}s[e]=0;}};rec(rec,0);
}
int main(){for(int e=0;e<5;e++)D[e]=ALL^bit(e)^bit((e+1)%5);out.open("c5-patterns.txt");for(int a=0;a<9;a++)for(int c=0;c<9;c++){generate(a,c);cerr<<a<<','<<c<<" total "<<accumulate(counts,counts+12,0LL)<<'\n';}for(int i=0;i<12;i++)if(counts[i])cerr<<"size "<<i<<" "<<counts[i]<<'\n';assert(accumulate(counts,counts+12,0LL)==457824);}
