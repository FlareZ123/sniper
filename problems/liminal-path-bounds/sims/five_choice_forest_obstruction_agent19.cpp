#include <bits/stdc++.h>
using namespace std;
using Part=array<unsigned char,6>;using F=array<int,4>;
const F prof[7]={{0,0,0,0},{1,1,1,1},{1,1,1,0},{1,1,0,0},{1,0,0,0},{0,0,0,0},{0,0,0,0}};
int main(){
const int C=20, T=3;
vector<Part> parts;map<Part,int> ids;Part p{};
function<void(int,int)> gen=[&](int i,int budget){if(i==6){ids[p]=parts.size();parts.push_back(p);return;}for(int c=0;c*(i+1)<=budget;c++){p[i]=c;gen(i+1,budget-c*(i+1));}};gen(0,C+5);
int P=parts.size();vector<int> before;vector<int> idx(P,-1);auto mass=[](Part p){int z=0;for(int i=0;i<6;i++)z+=(i+1)*p[i];return z;};
for(int j=0;j<P;j++)if(mass(parts[j])<=C){idx[j]=before.size();before.push_back(j);}
int B=before.size();assert(B==1513 && P==3833);vector<array<vector<int>,6>> menus(B);
for(int j=0;j<B;j++){menus[j][0]={before[j]};for(int x=1;x<=5;x++){set<int> out;for(int pi:menus[j][x-1]){Part q=parts[pi];q[0]++;out.insert(ids.at(q));q[0]--;for(int r=0;r<5;r++)if(q[r]){q[r]--;q[r+1]++;out.insert(ids.at(q));q[r+1]--;q[r]++;}}menus[j][x].assign(out.begin(),out.end());}}
// Exiting the pre-menu cap is a player win, never an adversary win.
auto trunc=[&](Part q){if(mass(q)<=C)return idx.at(ids.at(q));return -1;};
vector<vector<pair<int,int>>> choices(P);for(int j=0;j<P;j++)for(int r=1;r<=6;r++)if(parts[j][r-1]){Part q=parts[j];q[r-1]--;choices[j].push_back({r,trunc(q)});}
vector<F> fs;map<F,int> fid;for(int a=0;a<=4;a++)for(int b=0;b<=3;b++)for(int c=0;c<=2;c++)for(int d=0;d<=1;d++){F f={a,b,c,d};fid[f]=fs.size();fs.push_back(f);}int FF=fs.size();assert(FF==120);vector<F> aged;map<F,int> aid;for(int a=0;a<=3;a++)for(int b=0;b<=2;b++)for(int c=0;c<=1;c++){F f={a,b,c,0};aid[f]=aged.size();aged.push_back(f);}int A=aged.size();vector<array<int,7>> nextF(A);for(int a=0;a<A;a++)for(int r=1;r<=6;r++){F f=aged[a];for(int d=0;d<4;d++)f[d]+=prof[r][d];nextF[a][r]=fid.at(f);}
vector<vector<pair<int,int>>> fmenu(FF);for(int i=0;i<FF;i++){auto f=fs[i];set<pair<int,int>> out;for(int a=0;a<=f[0];a++)for(int b=0;b<=f[1];b++)for(int c=0;c<=f[2];c++)for(int d=0;d<=f[3];d++)if(a+b+c+d<=5)out.insert({5-a-b-c-d,aid.at(F{f[1]-b,f[2]-c,f[3]-d,0})});fmenu[i].assign(out.begin(),out.end());}
// safe[s][state]: avoid s stalls for the current horizon. Zero stalls
// is an already attained adversarial target. Each round reads only old.
vector<vector<unsigned char>> safe(T+1,vector<unsigned char>(B*FF,1));fill(safe[0].begin(),safe[0].end(),0);int initial=idx[ids.at(Part{})]*FF;vector<int> totals(T+1),first(T+1);int h=0;
while(!first[T] && h<73){auto old=safe;++h;int lossTotal=0;for(int target=1;target<=T;target++){vector<unsigned char> ok(A*P),okm(A*B*6);
for(int a=0;a<A;a++)for(int j=0;j<P;j++){bool any= target>1 && (idx[j]<0 || old[target-1][idx[j]*FF]);for(auto [r,b]:choices[j])if(b<0||old[target][b*FF+nextF[a][r]]){any=1;break;}ok[a*P+j]=any;}
for(int a=0;a<A;a++)for(int j=0;j<B;j++)for(int x=0;x<=5;x++){bool all=1;for(int k:menus[j][x])if(!ok[a*P+k]){all=0;break;}okm[(a*B+j)*6+x]=all;}
int loss=0;for(int j=0;j<B;j++)for(int i=0;i<FF;i++)if(safe[target][j*FF+i])for(auto [x,a]:fmenu[i])if(!okm[(a*B+j)*6+x]){safe[target][j*FF+i]=0;loss++;break;}totals[target]+=loss;lossTotal+=loss;if(!safe[target][initial]&&!first[target]){first[target]=h;cout<<"target "<<target<<" first forced at horizon "<<h<<" losing states "<<totals[target]<<"\n";}}
if(h%10==0)cerr<<"h="<<h<<" loss="<<lossTotal<<"\n";if(!lossTotal)break;
}
cout<<"first:";for(int t=1;t<=T;t++)cout<<" "<<first[t];cout<<"\n";
assert(first[1]==15 && first[2]==44 && first[3]==73);return 0;}
