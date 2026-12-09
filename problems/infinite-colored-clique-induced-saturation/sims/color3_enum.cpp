#include <bits/stdc++.h>
using namespace std; using U=uint64_t;
struct Cut{vector<int>A,B,S;U M,F;};
int n,m,I[16][16];vector<pair<int,int>> E;vector<Cut> cuts;U full;vector<U> pow3;
int H[16][16];int a=0;vector<int> V;
void setup(int N){
 n=N;E.clear();V.clear();cuts.clear();for(int i=0;i<n;i++)V.push_back(i);for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){I[i][j]=I[j][i]=E.size();E.emplace_back(i,j);}m=E.size();full=(1ull<<m)-1;
 pow3.assign(m+1,1);for(int i=1;i<=m;i++)pow3[i]=pow3[i-1]*3;
 for(int s=0;s<(1<<n);s++){
  if(__builtin_popcount(s)>2)continue;int R=((1<<n)-1)^s;
  for(int b=(R-1)&R;b;b=(b-1)&R){int aa=R^b;if(__builtin_popcount(aa)>__builtin_popcount(b)||(__builtin_popcount(aa)==__builtin_popcount(b)&&aa>b))continue;
   Cut q;for(int i:V){if(s>>i&1)q.S.push_back(i);else if(b>>i&1)q.B.push_back(i);else q.A.push_back(i);}q.M=q.F=0;for(int i:q.A)for(int j:q.B)q.M|=1ull<<I[i][j];if(q.S.size()==2)q.F=1ull<<I[q.S[0]][q.S[1]];cuts.push_back(q);
  }
 }
}
struct TestCut{vector<int>B,S;vector<int>colors;};
bool subembed(const TestCut &T,const vector<int>&D,const pair<int,int>&root,const vector<int>&rep,const vector<int>*cross){
 vector<pair<int,int>>f; int k=T.S.size();
 auto g=[&](int i,int j){if(i==j)return rep[i];if((i==root.first&&j==root.second)||(i==root.second&&j==root.first))return a;return H[i][j];};
 function<bool(int)>rec=[&](int i){if(i==(int)T.B.size())return true;int v=T.B[i];for(int w:D){if(cross&&(*cross)[w]!=T.colors[i])continue;bool good=true;for(auto [z,zz]:f)if(H[v][z]!=g(w,zz)){good=false;break;}if(!good)continue;f.emplace_back(v,w);if(rec(i+1))return true;f.pop_back();}return false;};
 for(int o=0;o<(k?2:1);o++){f.clear();if(k)f.emplace_back(T.S[0],o?root.second:root.first);if(k==2)f.emplace_back(T.S[1],o?root.first:root.second);if(rec(0))return true;}return false;
}
bool Hfree(pair<int,int>root,const vector<int>&rep){
 vector<int> f(n,-1);auto g=[&](int i,int j){if(i==j)return rep[i];if((i==root.first&&j==root.second)||(i==root.second&&j==root.first))return a;return H[i][j];};
 function<bool(int,int)>rec=[&](int i,int used){if(i==n)return true;for(int w:V){bool rootw=w==root.first||w==root.second;if(rootw&&(used>>w&1))continue;bool good=true;for(int j=0;j<i;j++)if(H[i][j]!=g(w,f[j])){good=false;break;}if(!good)continue;f[i]=w;if(rec(i+1,used|(rootw?1<<w:0)))return true;}return false;};return !rec(0,0);
}
vector<int> constantFails(array<U,3> ms){
 vector<TestCut> T[3];for(auto&q:cuts){if(q.F&&(q.F&ms[0])!=q.F)continue;for(int c=0;c<3;c++)if((q.M&ms[c])==q.M){T[c].push_back({q.A,q.S,{}});T[c].push_back({q.B,q.S,{}});}}
 for(int c=0;c<3;c++)if(T[c].empty())return {};
 vector<int>twin(n,-1);for(auto [i,j]:E){bool yes=true;for(int k:V)if(k!=i&&k!=j&&H[i][k]!=H[j][k]){yes=false;break;}if(yes)twin[i]=twin[j]=H[i][j];}
 vector<int>bad;
 for(int b=1;b<3;b++){
  bool found=false;for(auto r:E){if(H[r.first][r.second]!=b)continue;vector<int>D;for(int w:V)if(w!=r.first&&w!=r.second)D.push_back(w);
   for(int d=0;d<3;d++){if(d==twin[r.first]||d==twin[r.second])continue;vector<int>rep(n,d);
    for(int c=0;c<3;c++){bool ok=true;for(auto&cut:T[c])if(subembed(cut,D,r,rep,nullptr)){ok=false;break;}if(ok){found=true;break;}}
    if(found)break;
   }if(found)break;
  }if(!found)bad.push_back(b);
 }return bad;
}
bool variableFix(int b){
 vector<TestCut>T;
 for(auto&q:cuts){if(q.S.size()==2&&H[q.S[0]][q.S[1]]!=a)continue;for(int o=0;o<2;o++){auto&A=o?q.B:q.A;auto&B=o?q.A:q.B;vector<int>cs;bool good=true;for(int v:B){int c=H[v][A[0]];for(int w:A)if(H[v][w]!=c){good=false;break;}if(!good)break;cs.push_back(c);}if(good)T.push_back({B,q.S,cs});}}
 for(auto r:E){if(H[r.first][r.second]!=b)continue;vector<int>D;for(int w:V)if(w!=r.first&&w!=r.second)D.push_back(w);int k=D.size();vector<int>rep(n),cross(n);
  for(int t=0;t<(int)pow3[k];t++){int tt=t;for(int w:D){rep[w]=tt%3;tt/=3;}if(!Hfree(r,rep))continue;
   // Build forbidden partial assignments of cross colours rather than search each independently.
   vector<vector<pair<int,int>>> clauses;
   auto g=[&](int i,int j){if(i==j)return rep[i];if((i==r.first&&j==r.second)||(i==r.second&&j==r.first))return a;return H[i][j];};
   vector<pair<int,int>>f;vector<int>cs(n,-1);
   for(auto &cut:T){int s=cut.S.size();for(int o=0;o<(s?2:1);o++){f.clear();if(s)f.emplace_back(cut.S[0],o?r.second:r.first);if(s==2)f.emplace_back(cut.S[1],o?r.first:r.second);
    function<void(int)>rec=[&](int i){if(i==(int)cut.B.size()){vector<pair<int,int>>q;for(int w:D)if(cs[w]>=0)q.emplace_back(w,cs[w]);clauses.push_back(q);return;}int v=cut.B[i],c=cut.colors[i];for(int w:D){if(cs[w]>=0&&cs[w]!=c)continue;bool good=true;for(auto [z,zz]:f)if(H[v][z]!=g(w,zz)){good=false;break;}if(!good)continue;int old=cs[w];cs[w]=c;f.emplace_back(v,w);rec(i+1);f.pop_back();cs[w]=old;}};rec(0);
   }}
   sort(clauses.begin(),clauses.end());clauses.erase(unique(clauses.begin(),clauses.end()),clauses.end());
   for(int t=0;t<(int)pow3[k];t++){int tt=t;for(int w:D){cross[w]=tt%3;tt/=3;}bool ok=true;for(auto &q:clauses){bool match=true;for(auto [w,c]:q)if(cross[w]!=c){match=false;break;}if(match){ok=false;break;}}if(ok)return true;}
  }
 }return false;
}
string word(array<U,3>ms){string s;for(int i=0;i<m;i++)s+=char('0'+((ms[1]>>i&1)?1:(ms[2]>>i&1)?2:0));return s;}
array<U,3> masks(U t){array<U,3>ms={};for(int i=0;i<m;i++){ms[t%3]|=1ull<<i;t/=3;}return ms;}
U code(array<U,3>ms){U t=0;for(int c=1;c<3;c++)for(U bits=ms[c];bits;bits&=bits-1)t+=c*pow3[__builtin_ctzll(bits)];return t;}
vector<vector<int>> maps;
void makemaps(){maps.clear();vector<int>p=V;do{vector<int>mp;for(auto [i,j]:E)mp.push_back(I[p[i]][p[j]]);maps.push_back(mp);}while(next_permutation(p.begin(),p.end()));}
void decode(array<U,3>ms){for(int c=0;c<3;c++)for(U bits=ms[c];bits;bits&=bits-1){auto [i,j]=E[__builtin_ctzll(bits)];H[i][j]=H[j][i]=c;}}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):6;setup(N);makemaps();cerr<<"cuts "<<cuts.size()<<"\n";
 unordered_set<U>seen;int64_t leaves=0;set<array<int,3>>initial;
 // Generate normalized all-bad targets with actual a=0.
 for(auto &q:cuts){array<int,3>sz={(int)q.A.size(),(int)q.B.size(),(int)q.S.size()};if(!initial.insert(sz).second)continue;U m0=q.M|q.F;
  for(auto &q1:cuts){if(q1.M&m0||q1.F&q1.M)continue;U u=m0|q1.M|q1.F;if(__builtin_popcountll(full^u)<n-3)continue;
   for(auto&q2:cuts){if(q2.M&u||q2.F&q1.M||q2.F&q2.M)continue;array<U,3>ms={m0|q1.F|q2.F,q1.M,q2.M};U free=full^(ms[0]|ms[1]|ms[2]);leaves++;function<void(U)>rec=[&](U x){if(!x){seen.insert(code(ms));return;}U bit=x&-x;for(int c=0;c<3;c++){ms[c]|=bit;rec(x^bit);ms[c]^=bit;}};rec(free);
   }
  }
 }
 cerr<<"leaves "<<leaves<<" normalized "<<seen.size()<<"\n";
 int total=0,badcnt=0,varcnt=0;vector<U> remaining;while(!seen.empty()){
  U t=*seen.begin();auto ms=masks(t);decode(ms);total++;
  // Remove vertex orbit and interchange of colours 1/2 from the normalized set.
  for(auto&mp:maps){array<U,3>mm={};for(int i=0;i<m;i++){auto [v,w]=E[i];mm[H[v][w]]|=1ull<<mp[i];}seen.erase(code(mm));swap(mm[1],mm[2]);seen.erase(code(mm));}
  auto bad=constantFails(ms);if(bad.empty())continue;badcnt++;bool ok=true;vector<int>left;for(int b:bad)if(!variableFix(b)){ok=false;left.push_back(b);}
  if(ok)varcnt++;else{cout<<"FAIL "<<word(ms)<<" ";for(int b:left)cout<<b;cout<<"\n";remaining.push_back(t);}
  if(total%100==0)cerr<<"progress "<<total<<" bad "<<badcnt<<" variable "<<varcnt<<" remaining "<<remaining.size()<<" seen "<<seen.size()<<"\n";
 }
 cerr<<"DONE n="<<n<<" classes="<<total<<" constant="<<total-badcnt<<" variable="<<varcnt<<" remaining="<<remaining.size()<<"\n";
}
