// Exact relaxation conditional on one common sorted first-layer row-degree vector.
static vector<I> rowcap(int a,int b,const vector<I>& C,const vector<vector<I>>& V){
 struct Entry{int lo;vector<I> val;};
 vector<vector<Entry>> tab(b+1,vector<Entry>(b+1));
 for(int d=0;d<=b;d++)for(int f=d;f<=b;f++){
  auto &z=tab[d][f];z.lo=max(0,d+f-b);
  for(int c=z.lo;c<=d;c++)z.val.push_back(min(C[c],V[d-c][f-c]));
  for(size_t k=1;k<z.val.size();k++)assert(z.val[k-1]>=z.val[k]);
 }
 vector<I> best(a*b+1,-1);vector<int> d(a);
 function<void(int,int,int)> go=[&](int t,int lower,int S){
  if(t<a){for(int j=lower;j<=b;j++){d[t]=j;go(t+1,j,S+j);}return;}
  if(S<b)return;
  int k=S/b,r=S%b,cmin=b*k*(k-1)/2+r*k;
  int lo=0,hi=0;I cap=0;vector<const Entry*> pairs;
  for(int i=0;i<a;i++)for(int j=i+1;j<a;j++){
   auto &z=tab[d[i]][d[j]];lo+=z.lo;hi+=z.lo+(int)z.val.size()-1;cap+=z.val[0];pairs.push_back(&z);
  }
  if(hi<cmin||cap<=best[S])return;
  int extra=max(0,cmin-lo);
  if(!extra){best[S]=cap;return;}
  vector<I> dp(extra+1,-1);dp[0]=0;
  for(auto z:pairs){vector<I> nd(extra+1,-1);
   for(int i=0;i<=extra;i++)if(dp[i]>=0)
    for(int j=0;j<(int)z->val.size()&&i+j<=extra;j++)nd[i+j]=max(nd[i+j],dp[i]+z->val[j]);
   dp.swap(nd);
  }
  assert(dp[extra]>=0);best[S]=max(best[S],dp[extra]);
 };
 go(0,0,0);for(int S=b;S<=a*b;S++)assert(best[S]>=0);return best;
}
