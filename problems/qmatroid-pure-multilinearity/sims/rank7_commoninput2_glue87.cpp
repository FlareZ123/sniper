#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <fstream>
#include <set>
#include <map>
#include <cmath>
using namespace std;
using U=uint64_t;
int M[256][256],I[256],Tr[256],Fr[256];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=283;}return c;}
int pw(int a,int e){int r=1;while(e){if(e&1)r=M[r][a];a=M[a][a];e>>=1;}return r;}
int sm(int r,int v){return M[r][v&255] | (M[r][v>>8]<<8);}
vector<int> span(const vector<int>&B){vector<int>S{0};for(int b:B){int n=S.size();for(int i=0;i<n;i++)S.push_back(S[i]^b);}return S;}
vector<int> sorted(vector<int>x){sort(x.begin(),x.end());return x;}
vector<vector<int>> spaces(int n,int d){set<vector<int>>S{{0}};for(int k=0;k<d;k++){set<vector<int>>T;for(const auto&s:S)for(int b=1;b<(1<<n);b++)if(!binary_search(s.begin(),s.end(),b)){vector<int>v=s;for(int x:s)v.push_back(x^b);sort(v.begin(),v.end());T.insert(v);}S=move(T);}return {S.begin(),S.end()};}
vector<vector<int>> reps(int d){set<vector<int>>seen;vector<vector<int>>R;for(auto V:spaces(7,d-1)){vector<int>P;for(int v:V){P.push_back(2*v);P.push_back(2*v+1);}if(seen.count(P))continue;R.push_back(P);for(int z:P)if(z){vector<int>S;for(int v:P)S.push_back(M[I[z]][v]);seen.insert(sorted(S));}}return R;}
constexpr int WN=256,QN=16384;
struct Edge{int a,s,k;};
struct Quot{int q[256],rep[64];Quot(int a){auto E=span({1,a});fill(q,q+256,-1);int c=0;for(int x=0;x<256;x++)if(q[x]<0){rep[c]=x;for(int e:E)q[x^e]=c;c++;}assert(c==64);for(int x=0;x<256;x++)for(int y=0;y<256;y++)assert(q[x^y]==(q[x]^q[y]));}int encode(int v){return q[v&255]|((v>>8)<<6);}int decode(int x){return rep[x&63]|((x>>6)<<8);}};
struct Row{vector<U> bits;int count=0;};
struct Stats{U p=0,first=0,second=0,third=0,non=0,scalar=0;};
U bx(U x,int s){if(s&1)x=((x&0x5555555555555555ULL)<<1)|((x&0xAAAAAAAAAAAAAAAAULL)>>1);if(s&2)x=((x&0x3333333333333333ULL)<<2)|((x&0xCCCCCCCCCCCCCCCCULL)>>2);if(s&4)x=((x&0x0F0F0F0F0F0F0F0FULL)<<4)|((x&0xF0F0F0F0F0F0F0F0ULL)>>4);if(s&8)x=((x&0x00FF00FF00FF00FFULL)<<8)|((x&0xFF00FF00FF00FF00ULL)>>8);if(s&16)x=((x&0x0000FFFF0000FFFFULL)<<16)|((x&0xFFFF0000FFFF0000ULL)>>16);if(s&32)x=(x<<32)|(x>>32);return x;}
struct Search{
 int A,H,coset; Quot Q; vector<Row>rows;Stats st;ostream&out;vector<int>E;bool stop;
 Search(int a,int h,int co,ostream&out,bool stop):A(a),H(h),coset(co),Q(a),rows(256),out(out),E(span({1,a})),stop(stop){bool V[256]={};int n=0;for(int t=0;t<256;t++){int v=Tr[t]|(Tr[M[h][t]]<<1);if(v==coset){V[t]=true;n++;}}assert(n==64&&coset!=0&&!V[0]);
 for(int r=2;r<256;r++){auto&row=rows[r];row.bits.resize(64*WN);bool used[256]={};vector<int>S;for(int x:E)for(int y:E){int v=x^M[r][y];if(!used[v]){S.push_back(v);used[v]=true;}}for(int q=0;q<64;q++){int f=Q.rep[q];if(used[f])continue;vector<int>T;for(int x:S)T.push_back(I[f^x]);for(int c=0;c<256;c++){bool ok=true;for(int t:T)if(V[M[c][t]]){ok=false;break;}if(ok){row.bits[c]|=1ULL<<q;row.count++;}}}for(int s=1;s<64;s++)for(int j=0;j<WN;j++)row.bits[s*WN+j]=bx(row.bits[j],s);}}
 vector<int> choose(const vector<int>&P){vector<int>B;double best=1e100;for(int x:P)if(x>1)for(int y:P)if(y&&y!=1&&y!=x&&y!=(x^1)){vector<int>b{1,x,y};auto V=span(b);double score=log((double)rows[x].count/QN);for(int s=1;s<4;s++)for(int t=0;t<4;t++)if(t<(t^s))score+=log((double)rows[M[V[t^4]][I[V[s]]]].count/QN);if(score<best){best=score;B=b;}}assert(B.size()==3);auto V=span(B);for(int x:P)if(find(V.begin(),V.end(),x)==V.end()){B.push_back(x);break;}return B;}
 void solve(const vector<int>&P){st.p++;auto B=choose(P),V=span(B);assert(sorted(V)==P);vector<Edge>es[4];for(int d=1;d<4;d++)for(int s=1;s<(1<<d);s++)for(int a=0;a<(1<<d);a++)if(a<(a^s))es[d].push_back({a,s,M[V[a^(1<<d)]][I[V[s]]]});for(int d=1;d<4;d++)sort(es[d].begin(),es[d].end(),[&](Edge x,Edge y){return rows[x.k].count<rows[y.k].count;});int F[16]={};int S1=Q.q[V[2]],S2=Q.q[M[A][V[2]]];auto dfs=[&](auto&&self,int d,bool seen)->bool{int hi[28];const U*mask[28];int m=0;for(auto e:es[d]){int z=Q.encode(F[e.a]^sm(e.k,F[e.s]));hi[m]=z>>6;mask[m]=rows[e.k].bits.data()+WN*(z&63);m++;}for(int w=0;w<WN;w++){U u=mask[0][w^hi[0]];for(int j=1;j<m&&u;j++)u&=mask[j][w^hi[j]];while(u){int x=(w<<6)|__builtin_ctzll(u);u&=u-1;int f=Q.decode(x);if(d==1&&min({x,x^S1,x^S2,x^S1^S2})!=x)continue;if(d==1)st.first++;if(d==2)st.second++;bool n=seen||w;if(d==3){st.third++;if(!n){st.scalar++;continue;}st.non++;out<<"WIT "<<A<<" "<<H<<" "<<coset<<" P";for(int p:B)out<<" "<<p;out<<" F "<<F[2]<<" "<<F[4]<<" "<<f<<"\n";if(stop)return true;continue;}for(int j=0;j<(1<<d);j++)F[j^(1<<d)]=F[j]^f;if(self(self,d+1,n))return true;}}return false;};dfs(dfs,1,false);}
};
int main(int argc,char**argv){for(int a=0;a<256;a++)for(int b=0;b<256;b++){M[a][b]=mul(a,b);if(M[a][b]==1)I[a]=b;}for(int a=0;a<256;a++){int x=a,t=0;for(int j=0;j<8;j++){t^=x;x=M[x][x];}assert(t==0||t==1);Tr[a]=t;}auto Ps=reps(4),Es=reps(2);assert(Ps.size()==791&&Es.size()==43&&Es[40][2]==188);for(int p:Ps[790])assert(pw(p,16)==p);vector<int>tops{2,6,8,12,24,32,46,188};int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):8,pl=argc>3?atoi(argv[3]):0,ph=argc>4?atoi(argv[4]):791;ofstream out(argc>5?argv[5]:"input2.wit");bool stop=argc>6&&atoi(argv[6]);int H=argc>7?atoi(argv[7]):188,co=argc>8?atoi(argv[8]):2;for(int i=lo;i<hi;i++){Search s(tops[i],H,co,out,stop);for(int j=pl;j<ph;j++){if(j==790)continue;auto old=s.st;s.solve(Ps[j]);if(j%25==0||j+1==ph||s.st.non!=old.non){auto&t=s.st;cout<<"PROG "<<i<<" "<<tops[i]<<" H "<<H<<" C "<<co<<" P "<<j<<" "<<t.p<<" FIRST "<<t.first<<" SECOND "<<t.second<<" THIRD "<<t.third<<" SCALAR "<<t.scalar<<" NON "<<t.non<<endl;out.flush();}}auto&t=s.st;cout<<"DONE "<<i<<" "<<tops[i]<<" "<<H<<" "<<co<<" "<<pl<<" "<<ph<<" "<<t.p<<" "<<t.first<<" "<<t.second<<" "<<t.third<<" "<<t.scalar<<" "<<t.non<<endl;}}
