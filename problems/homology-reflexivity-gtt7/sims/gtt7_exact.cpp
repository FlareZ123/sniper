// Exact exhaustive GTT(7) half-integrality verifier. See manuscript Sections 3--6.
// Build: g++ -O3 -std=c++17 gtt7_exact.cpp -o gtt7_exact
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;using I=long long;
struct Row{int a[3],s[3];};
vector<Row> two,three; int K; vector<int> curP;
using State=array<int8_t,13>;
unordered_set<U> seen;
U states=0,candStates=0,bases=0,invertible=0,signs=0,inside=0,fail2=0,fail3=0;
using Vec=array<int,13>;
bool invert(const vector<Vec>&rows,const vector<int>&sel,int k,I inv[13][13],I &den){
 I a[13][26]={};for(int i=0;i<k;i++){for(int j=0;j<k;j++)a[i][j]=rows[sel[i]][j];a[i][i+k]=1;}
 I prev=1;
 for(int l=0;l<k;l++){
  int t=l;while(t<k&&!a[t][l])t++;if(t==k)return false;if(t!=l)for(int j=0;j<2*k;j++)swap(a[t][j],a[l][j]);
  I p=a[l][l];for(int i=0;i<k;i++)if(i!=l){for(int j=0;j<2*k;j++)if(j!=l){__int128 num=(__int128)p*a[i][j]-(__int128)a[i][l]*a[l][j];assert(num%prev==0);__int128 q=num/prev;assert(q>=LLONG_MIN&&q<=LLONG_MAX);a[i][j]=(I)q;}a[i][l]=0;}prev=p;
 }
 den=abs(prev);for(int i=0;i<k;i++){assert(a[i][i]==prev);for(int j=0;j<k;j++)inv[i][j]=a[i][j+k]*(prev>0?1:-1);}
 // Check the returned inverse against the original matrix exactly.
 for(int i=0;i<k;i++)for(int j=0;j<k;j++){I q=0;for(int l=0;l<k;l++)q+=rows[sel[i]][l]*inv[l][j];assert(q==(i==j?den:0));}
 return true;
}
vector<Vec> compressed(const vector<Row>&rs,const State&p,int l){vector<Vec>out;for(auto r:rs){Vec a{};for(int j=0;j<l;j++){int x=p[r.a[j]];if(x)a[abs(x)-1]+=r.s[j]*(x>0?1:-1);}out.push_back(a);}return out;}
void test(const State&p,int k){
 vector<Vec> th=compressed(three,p,3),tw=compressed(two,p,2),cand;
 for(auto a:th){int norm=0;for(int j=0;j<k;j++)norm+=abs(a[j]);if(norm<2)continue;for(int j=0;j<k;j++)if(a[j]){if(a[j]<0)for(int h=0;h<k;h++)a[h]=-a[h];break;}cand.push_back(a);}sort(cand.begin(),cand.end());cand.erase(unique(cand.begin(),cand.end()),cand.end());
 int m=cand.size();if(m<k)return;
 vector<int>sel(k);function<void(int,int)>visit=[&](int i,int from){if(i<k){for(int j=from;j<=m-(k-i);j++){sel[i]=j;visit(i+1,j+1);}return;}
  bases++;I inv[13][13],den;if(!invert(cand,sel,k,inv,den))return;invertible++;
  for(int j=0;j<k;j++){I mx=0,tot=0;for(int l=0;l<k;l++){mx=max(mx,abs(inv[j][l]));tot+=abs(inv[j][l]);}if(mx-(tot-mx)>=den)return;} // no sign choice can lie strictly inside
  I x[13]={};for(int j=0;j<k;j++)for(int l=0;l<k;l++)x[j]-=inv[j][l];unsigned old=0;
  for(unsigned s=0;s<(1u<<k);s++){
   unsigned g=s^(s>>1);if(s){unsigned diff=g^old;int l=__builtin_ctz(diff);I sg=(g&diff)?2:-2;for(int j=0;j<k;j++)x[j]+=sg*inv[j][l];}old=g;signs++;
   bool ok=true;for(int j=0;j<k;j++)if(abs(x[j])>=den){ok=false;break;}if(!ok)continue;inside++;
   for(auto &a:tw){I v=0;for(int j=0;j<k;j++)v+=a[j]*x[j];if(v>0){ok=false;break;}}if(!ok){fail2++;continue;}
   for(auto &a:th){I v=0;for(int j=0;j<k;j++)v+=a[j]*x[j];if(abs(v)>den){ok=false;break;}}if(!ok){fail3++;continue;}
   cerr<<"COUNTEREXAMPLE denominator "<<den<<" values ";for(int j=0;j<K;j++){int u=p[j];cerr<<(u?x[abs(u)-1]*(u>0?1:-1):0)<<" ";}cerr<<" mask "<<curP[0]<<endl;exit(1);
  }
 };visit(0,0);
}
int canon(State &p){int ids[14]={},k=0;for(int i=0;i<K;i++){int x=p[i];if(!x)continue;int a=abs(x),s=x>0?1:-1;if(!ids[a])ids[a]=s*(++k);p[i]=s*ids[a];}return k;}
U key(const State&p){U u=0;for(int i=0;i<K;i++)u=u*27+(p[i]>0?2*p[i]-1:-2*p[i]);return u;}
void merge(State &p,int a,int b){ // a+b=0, signed labels
 if(abs(a)==abs(b)){if(a==-b)return;for(int i=0;i<K;i++)if(abs(p[i])==abs(a))p[i]=0;return;}
 if(a==0)swap(a,b);if(b==0){for(int i=0;i<K;i++)if(abs(p[i])==abs(a))p[i]=0;return;}
 int s=(a>0)==(b>0)?-1:1;for(int i=0;i<K;i++)if(abs(p[i])==abs(a))p[i]=(p[i]>0?1:-1)*s*abs(b);
}
bool closure(State &p,int &k){ // merge all SCCs of order constraints, return false if no change
 bool changed=false;while(true){uint32_t reach[27];for(int i=0;i<=2*k;i++)reach[i]=1u<<i;
 auto index=[](int x){return x>0?2*x-1:-2*x;};
 for(auto r:two){int a=p[r.a[0]]*r.s[0],b=p[r.a[1]]*r.s[1]; // a+b<=0 => a<=-b; b<=-a
 reach[index(a)]|=1u<<index(-b);reach[index(b)]|=1u<<index(-a);}
 for(int l=0;l<=2*k;l++)for(int i=0;i<=2*k;i++)if((reach[i]>>l)&1)reach[i]|=reach[l];
 bool again=false;for(int a=0;a<=2*k&&!again;a++)for(int b=a+1;b<=2*k;b++)if((reach[a]>>b&1)&&(reach[b]>>a&1)){auto label=[](int x){return x%2?(x+1)/2:-x/2;};merge(p,label(a),-label(b));k=canon(p);again=true;changed=true;break;}
 if(!again)return changed;}
}
void walk(State p){int k=canon(p);closure(p,k);U id=key(p);if(!seen.insert(id).second)return;states++;
 if(k>0&&k<=(int)three.size()){
  uint32_t all=0;int ct=0;for(auto r:three){int a[14]={};for(int j=0;j<3;j++){int x=p[r.a[j]];if(x)a[abs(x)]+=r.s[j]*(x>0?1:-1);}int norm=0;for(int j=1;j<=k;j++){if(a[j])all|=1u<<(j-1);norm+=abs(a[j]);}if(norm>=2)ct++;}
  if(all==((1u<<k)-1)&&ct>=k){candStates++;test(p,k);}
 }
 for(auto r:two){int a=p[r.a[0]]*r.s[0],b=p[r.a[1]]*r.s[1];if(a==-b)continue;State q=p;merge(q,a,b);walk(q);}
}
int main(){int N=7,ix[7][7],e=0;vector<pair<int,int>>edges;vector<array<int,3>>tris;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)ix[i][j]=e++,edges.push_back({i,j});for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int l=j+1;l<N;l++)tris.push_back({ix[i][j],ix[j][l],ix[i][l]});vector<bool> mark(1<<e);int count=0,posets=0;auto t0=chrono::steady_clock::now();
 for(int m=0;m<(1<<e);m++){if(mark[m]||__builtin_popcount((unsigned)m)<8)continue;bool ok=true;for(auto t:tris)if((m>>t[0]&1)&&(m>>t[1]&1)&&!(m>>t[2]&1)){ok=false;break;}if(!ok)continue;posets++;
 int pred[7]={},succ[7]={};for(int i=0;i<e;i++)if(m>>i&1){auto[a,b]=edges[i];pred[b]|=1<<a;succ[a]|=1<<b;}
 int ord[7];function<void(int,int,int)> orbit=[&](int k,int left,int mask){if(!left){mark[mask]=true;return;}for(int i=0;i<N;i++)if((left>>i&1)&&!(pred[i]&left)){int add=0;for(int j=0;j<k;j++)if(succ[ord[j]]>>i&1)add|=1<<ix[j][k];ord[k]=i;orbit(k+1,left^(1<<i),mask|add);}};orbit(0,(1<<N)-1,0);
 int idx[21];K=0;for(int i=0;i<e;i++)idx[i]=(m>>i&1)?-1:K++;two.clear();three.clear();for(auto t:tris){Row row{};int c=0,fix=0;for(int j=0;j<3;j++){int s=j==2?-1:1;if(idx[t[j]]<0)fix+=s;else{row.a[c]=idx[t[j]];row.s[c++]=s;}}if(c==2){for(int j=0;j<2;j++)row.s[j]*=fix;two.push_back(row);}if(c==3)three.push_back(row);}
 if(three.empty()||K>(int)(two.size()+three.size()))continue;
 curP={m};seen.clear();State p{};for(int i=0;i<K;i++)p[i]=i+1;U st=states;walk(p);count++;
 if(count%100==0)cerr<<count<<" total "<<states<<" cand "<<candStates<<" bases "<<bases<<" signs "<<signs<<" last "<<states-st<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<endl;
 }
 cout<<"done "<<count<<" states "<<states<<" cand "<<candStates<<" bases "<<bases<<" invertible "<<invertible<<" signs "<<signs<<" inside "<<inside<<" fail2 "<<fail2<<" fail3 "<<fail3<<" posets "<<posets<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<endl;
 assert(posets==1790&&count==1441&&states==2006563&&candStates==216442&&bases==70398&&invertible==4946&&signs==308032&&inside==42&&fail2+fail3==inside);
}
