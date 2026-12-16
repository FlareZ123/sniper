#define main symmetric_main
#include "affine-p5-five-factor-agent6.cpp"
#undef main

using u64=uint64_t;
using P4=array<int,4>;
struct Target { vector<int> K; array<int,24> n; };
vector<Target> targets;
unordered_map<u64, vector<int>> lookup;
u64 pw[24];
int mod7(int x){x%=7;return x<0?x+7:x;}
void generate_targets(const vector<int>&K,int ki){
 int a[24][25]{};for(int g=0;g<24;g++){for(int k:K)a[g][mt[g][k]]++;a[g][24]=5;}
 vector<int> piv,free;int r=0;
 for(int c=0;c<24;c++){int i=r;while(i<24&&!a[i][c])i++;if(i==24){free.push_back(c);continue;}for(int j=c;j<=24;j++)swap(a[r][j],a[i][j]);int v=1;while(v*a[r][c]%7!=1)v++;for(int j=c;j<=24;j++)a[r][j]=v*a[r][j]%7;for(int i=0;i<24;i++)if(i!=r&&a[i][c]){int v=a[i][c];for(int j=c;j<=24;j++)a[i][j]=mod7(a[i][j]-v*a[r][j]);}piv.push_back(c);r++;}
 if(free.empty())return;
 array<int,24> n{};size_t old=targets.size();
 function<void(int,int)> rec=[&](int k,int sum){if(k==(int)free.size()){int s=sum;for(int i=0;i<r;i++){int v=a[i][24];for(int c:free)v-=a[i][c]*n[c];v=mod7(v);if(v>5)return;n[piv[i]]=v;s+=v;}if(s!=24||*max_element(n.begin(),n.end())==1)return;for(int g=0;g<24;g++){int v=0;for(int h:K)v+=n[mt[g][h]];if(v!=5)return;}u64 code=0;for(int i=0;i<24;i++)code+=pw[i]*n[i];lookup[code].push_back(targets.size());targets.push_back({K,n});return;}for(int x=0;x<=min(5,24-sum);x++){n[free[k]]=x;rec(k+1,sum+x);}};rec(0,0);
 if(targets.size()!=old)cerr<<"K="<<ki<<" null="<<free.size()<<" targets="<<targets.size()-old<<" total="<<targets.size()<<"\n";
}
vector<vector<int>> fours(bool left){
 set<P4> seen;vector<vector<int>> out;for(int a=0;a<24;a++)for(int b=a;b<24;b++)for(int c=b;c<24;c++){P4 P{0,a,b,c};if(seen.count(P))continue;out.emplace_back(P.begin(),P.end());for(int j:P){P4 R;for(int i=0;i<4;i++)R[i]=left?mt[P[i]][it[j]]:mt[it[j]][P[i]];sort(R.begin(),R.end());seen.insert(R);if(left)for(int h=0;h<24;h++)if(H[h][1]==0){P4 T;for(int i=0;i<4;i++)T[i]=mt[mt[h][R[i]]][it[h]];sort(T.begin(),T.end());seen.insert(T);}}}return out;
}
int main(int argc,char**argv){init();pw[0]=1;for(int i=1;i<24;i++)pw[i]=6*pw[i-1];auto reps=multiset_reps();assert(reps.size()==413);for(int ki=0;ki<413;ki++)generate_targets(reps[ki],ki);cerr<<"all targets="<<targets.size()<<" unique count vectors="<<lookup.size()<<"\n";if(argc>1&&string(argv[1])=="counts")return 0;
 int mode=argc>1?atoi(argv[1]):0;vector<vector<int>> bs,ds;for(int b=0;b<24;b++){int m=min(b,it[b]);for(int h=0;h<24;h++)if(H[h][1]==0){int t=mt[mt[h][b]][it[h]];m=min({m,t,it[t]});}if(b==m)bs.push_back({0,b});if(b<=it[b])ds.push_back({0,b});}if(mode==0)ds=fours(false);else bs=fours(true);cerr<<"mode="<<mode<<" B="<<bs.size()<<" D="<<ds.size()<<"\n";
 int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):bs.size();assert(0<=lo&&lo<=hi&&hi<=(int)bs.size());int dlo=argc>4?atoi(argv[4]):0,dhi=argc>5?atoi(argv[5]):ds.size();assert(0<=dlo&&dlo<=dhi&&dhi<=(int)ds.size());long long patterns=0,matched=0,pairs=0;
 for(int bi=lo;bi<hi;bi++){auto&B=bs[bi];for(int di=dlo;di<dhi;di++){auto&D=ds[di];u64 code[24]{};array<int,24> counts[24]{};vector<int> valid;for(int c=0;c<24;c++){for(int b:B)for(int d:D)counts[c][mt[mt[b][c]][d]]++;if(*max_element(counts[c].begin(),counts[c].end())<=5){valid.push_back(c);for(int h=0;h<24;h++)code[c]+=pw[h]*counts[c][h];}}for(int a:valid)for(int b:valid)if(b>=a)for(int c:valid)if(c>=b){patterns++;auto p=lookup.find(code[a]+code[b]+code[c]);if(p==lookup.end())continue;array<int,24> n;bool ok=1;for(int h=0;h<24;h++){n[h]=counts[a][h]+counts[b][h]+counts[c][h];if(n[h]>5){ok=0;break;}}if(!ok)continue;matched++;for(int i:p->second){auto&T=targets[i];assert(T.n==n);pairs++;vector<vector<int>> m={B,{a,b,c},D};vector<V>trans,right;if(solve(m,T.K,trans,right)){cout<<"FOUND mode="<<mode<<"\n";for(auto&f:m){for(int h:f)cout<<h<<' ';cout<<'\n';}for(int h:T.K)cout<<h<<' ';cout<<"\ntranslations ";for(auto v:trans)cout<<v[0]<<v[1]<<' ';cout<<"\nw ";for(auto v:right)cout<<v[0]<<v[1]<<' ';cout<<endl;return 1;}}}}cerr<<"B="<<bi<<" patterns="<<patterns<<" matched="<<matched<<" tested="<<tested<<" viable="<<viable<<" nodes="<<nodes<<endl;}
 cout<<"NONE mode="<<mode<<" B range="<<lo<<' '<<hi<<" B total="<<bs.size()<<" D total="<<ds.size()<<" D range="<<dlo<<' '<<dhi<<" patterns="<<patterns<<" matched="<<matched<<" pairs="<<pairs<<" tested="<<tested<<" viable="<<viable<<" nodes="<<nodes<<" dims:";for(int i=0;i<33;i++)if(dims[i])cout<<' '<<i<<':'<<dims[i];cout<<endl;
}
