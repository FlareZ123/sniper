#include <array>
#include <vector>
#include <map>
#include <fstream>
#include <iostream>
#include <algorithm>
#include <bit>
using namespace std;
constexpr int N=7,Q=8;
const string rows[N]={"6666636666765455472526677233664723444472346646234","6666742666364375257526665622634374453437436665652","6656325644544166561557612121637333374777456666343","6766632716771161166117117711611161177777356166642","7455354645631174527116161111616111177277726366636","4322333511531141124115115311411241153222224322333","5555444511113141111413363331212223221233313422232"};
int guess(int i,int h,int a,int b){return (rows[i][7*((a^h)-1)+(b^h)-1]-'0')^h;}
int id(int i,int h,int a,int b,int x,int H){if(H==255){a^=h;b^=h;x^=h;h=0;}return ((((i*8+h)*8+a)*8+b)*8+x)+1;}
using Clause=vector<int>;
int main(int argc,char**argv){int H=argc>1?atoi(argv[1]):1;int maxk=argc>2?atoi(argv[2]):2;int target=argc>3?atoi(argv[3]):0;vector<int> masks;for(int m=1;m<128;m++)if((target?m==target:popcount((unsigned)m)==maxk))masks.push_back(m);array<map<Clause,string>,128> C;long long worlds=0;for(int h=0;h<8;h++)for(int k=h+1;k<8;k++){if(H==255&&h!=0)continue;array<int,N>w;auto rec=[&](auto&&self,int i)->void{if(i<N){for(int c=0;c<8;c++)if(c!=h&&c!=k&&(i==0||w[i-1]!=c)){w[i]=c;self(self,i+1);}return;}if(w[0]==w[N-1])return;
    // The pair criterion applies only when BOTH hub colours are absent from the rim.
    // The recursion excludes h and k by construction; keep this explicit guard so
    // future changes to the word generator cannot silently add invalid witnesses.
    if(find(w.begin(),w.end(),h)!=w.end()||find(w.begin(),w.end(),k)!=w.end())return;
    worlds++;int hit=0;for(int j=0;j<N;j++){int a=w[(j+N-1)%N],b=w[(j+1)%N];if(guess(j,h,a,b)==w[j]||guess(j,k,a,b)==w[j])hit|=1<<j;}if(popcount((unsigned)hit)>maxk)return;for(int m:masks)if((m&hit)==hit){Clause c;for(int j=0;j<N;j++)if((m>>j)&1){int a=w[(j+N-1)%N],b=w[(j+1)%N];c.push_back(id(j,h,a,b,w[j],H));c.push_back(id(j,k,a,b,w[j],H));}sort(c.begin(),c.end());c.erase(unique(c.begin(),c.end()),c.end());int n=0;for(int j=N-1;j>=0;j--)n=8*n+w[j];C[m].try_emplace(c,"w "+to_string(h)+" "+to_string(k)+" "+to_string(n));}};rec(rec,0);}cerr<<"worlds "<<worlds<<"\n";for(int m:masks){for(int i=0;i<N;i++)if((m>>i)&1)for(int h=0;h<(H==255?1:8);h++)for(int a=0;a<8;a++)if(a!=h)for(int b=0;b<8;b++)if(b!=h){Clause c;for(int x=0;x<8;x++)if(x!=h&&x!=a&&x!=b)c.push_back(id(i,h,a,b,x,H));string args=to_string(i)+" "+to_string(h)+" "+to_string(a)+" "+to_string(b);C[m].try_emplace(c,"d "+args);for(int x:c)for(int y:c)if(x<y)C[m].try_emplace(Clause{-y,-x},"m "+args+" "+to_string((x-1)%8)+" "+to_string((y-1)%8));}string stem="cert-"+to_string(H)+"-"+to_string(m);ofstream f(stem+".cnf"),wf(stem+".wit");f<<"p cnf "<<N*8*8*8*8<<" "<<C[m].size()<<"\n";for(auto&[c,w]:C[m]){for(int l:c)f<<l<<" ";f<<"0\n";wf<<w<<"\n";}cerr<<m<<" "<<C[m].size()<<"\n";}}
